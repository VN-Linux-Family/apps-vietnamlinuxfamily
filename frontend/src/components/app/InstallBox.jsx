import { useEffect, useRef, useState } from 'react'
import { useLocale } from '../../i18n/useLocale.jsx'
import { IconCheck, IconCopy, IconDownload } from '../icons'
import {
  caramosInstallUrl, terminalInstallCommand, installScriptUrl, flatpakrefUrl, isFromCaramos, INSTALL_SOURCES,
} from '../../lib/install'
import './InstallBox.css'

// The browser cannot tell whether caramos-app:// opened anything, so after this
// long we say what to do if the App Center did not open.
const HINT_DELAY_MS = 4000

// Install box for apps that are on Flathub. Visitors who came from the CaramOS
// App Center (?from=caramos) see the CaramOS button first, everyone else the
// terminal command first. Apps the App Center installs its own way (appCenterId,
// not on Flathub) get only the CaramOS button. Render it with key={flatpakId ||
// appCenterId} so it starts fresh for each app.
// source: where CaramOS installs it from (lib/install.js installSourceOf), shown as
// "Nguồn cài: …"; a community build also says who packages it (packagedBy) and
// that the developer does not support it.
export default function InstallBox({ flatpakId, appCenterId, source = null, packagedBy = '' }) {
  const { t, locale } = useLocale()
  const [caramosFirst] = useState(isFromCaramos)
  const [copied, setCopied] = useState(false)
  const [showHint, setShowHint] = useState(false)
  const hintTimer = useRef(null)
  const copyTimer = useRef(null)
  const codeRef = useRef(null)

  useEffect(() => () => {
    clearTimeout(hintTimer.current)
    clearTimeout(copyTimer.current)
  }, [])

  const command = flatpakId ? terminalInstallCommand(flatpakId) : ''
  // Fresh Ubuntu installs may not have curl ("curl: command not found").
  const [curlBefore, curlAfter = ''] = t('curlMissing').split('{command}')

  const copyCommand = async () => {
    try {
      await navigator.clipboard.writeText(command)
      setCopied(true)
      clearTimeout(copyTimer.current)
      copyTimer.current = setTimeout(() => setCopied(false), 2000)
    } catch {
      // No clipboard access: select the command so Ctrl+C works.
      const range = document.createRange()
      range.selectNodeContents(codeRef.current)
      window.getSelection().removeAllRanges()
      window.getSelection().addRange(range)
    }
  }

  const onCaramosClick = () => {
    setShowHint(false)
    clearTimeout(hintTimer.current)
    hintTimer.current = setTimeout(() => setShowHint(true), HINT_DELAY_MS)
  }

  const caramosButton = (
    <a
      href={caramosInstallUrl(flatpakId || appCenterId)}
      onClick={onCaramosClick}
      className={caramosFirst || !flatpakId ? 'btn btn-primary btn-lg' : 'btn btn-secondary'}
    >
      <IconDownload /> {t('installOnCaramos')}
    </a>
  )

  const label = source && INSTALL_SOURCES[source]
  const sourceLine = label && (
    <div className="install-box-source">
      <p className="install-box-steps">
        {locale === 'vi' ? 'Nguồn cài: ' : 'Source: '}<strong>{label[locale === 'vi' ? 0 : 1]}</strong>
      </p>
      {source === 'community' && (
        <p className="install-box-warning" role="note">
          {locale === 'vi'
            ? `Hãng không làm bản cho Linux. Bản này do ${packagedBy || 'cộng đồng'} đóng gói, không phải của hãng, và hãng không hỗ trợ nó: gặp lỗi thì báo cho người đóng gói. App Center hỏi lại trước khi cài.`
            : `The developer makes no Linux version. This one is packaged by ${packagedBy || 'the community'}, not by the developer, who does not support it: report problems to the packager. The App Center asks again before it installs it.`}
        </p>
      )}
    </div>
  )

  const hint = showHint && (
    <p className="install-box-hint" role="status">
      {t(!flatpakId ? 'caramosHintUpdate' : caramosFirst ? 'caramosHintBelow' : 'caramosHintAbove')}
    </p>
  )

  if (!flatpakId) {
    return (
      <section className="install-box" aria-labelledby="install-box-title">
        <h2 id="install-box-title" className="install-box-title">{t('install')}</h2>
        {sourceLine}
        <div className="install-box-caramos">
          {caramosButton}
          {hint}
        </div>
        <p className="install-box-note">{t(source === 'community' ? 'appCenterOnlyCommunity' : 'appCenterOnly')}</p>
      </section>
    )
  }

  const terminal = (
    <div className="install-box-terminal">
      {caramosFirst && <h3 className="install-box-label">{t('otherLinux')}</h3>}
      <p className="install-box-steps">{t('terminalSteps')}</p>
      <div className="install-command">
        <code ref={codeRef}>{command}</code>
        <button type="button" onClick={copyCommand} className="install-copy" title={t('copyCommand')}>
          {copied ? <><IconCheck /> {t('copied')}</> : <><IconCopy /> {t('copyCommand')}</>}
        </button>
      </div>
      <p className="install-box-note">
        {curlBefore}<code>sudo apt install curl</code>{curlAfter}
      </p>
    </div>
  )

  return (
    <section className="install-box" aria-labelledby="install-box-title">
      <h2 id="install-box-title" className="install-box-title">{t('install')}</h2>
      {sourceLine}
      {caramosFirst ? (
        <>
          <div className="install-box-caramos">
            {caramosButton}
            {hint}
          </div>
          {terminal}
        </>
      ) : (
        <>
          {terminal}
          <div className="install-box-caramos">
            <span className="install-box-label">{t('usingCaramos')}</span>
            {caramosButton}
            {hint}
          </div>
        </>
      )}
      <p className="install-box-more">
        <span>
          <a href={flatpakrefUrl(flatpakId)}>{t('downloadFlatpakref')}</a>
          {' '}<span className="install-box-muted">({t('flatpakrefHint')})</span>
        </span>
        <a href={installScriptUrl} target="_blank" rel="noopener">{t('viewScript')}</a>
      </p>
    </section>
  )
}
