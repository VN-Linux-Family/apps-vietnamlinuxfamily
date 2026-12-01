import { useEffect, useState } from 'react'
import { Link, useSearchParams } from 'react-router-dom'
import { useLocale } from '../i18n/useLocale.jsx'
import { api } from '../lib/api'
import { tr } from '../lib/alt'
import { AppIcon, AppPicker, ContributeNotice, useContributor } from '../components/alt/parts'
import { IconArrowLeft, IconX } from '../components/icons'
import './Alternatives.css'

export default function ProposeSoftware() {
  const { locale } = useLocale()
  const [params] = useSearchParams()
  const { canContribute } = useContributor()
  const [name, setName] = useState(params.get('name') || '')
  const [vendor, setVendor] = useState('')
  const [category, setCategory] = useState('')
  const [otherNames, setOtherNames] = useState('')
  const [apps, setApps] = useState([])
  const [categories, setCategories] = useState([])
  const [state, setState] = useState({ kind: '' })

  useEffect(() => { api.getCategories().then(c => setCategories(Array.isArray(c) ? c : [])).catch(() => {}) }, [])

  const submit = async (e) => {
    e.preventDefault()
    setState({ kind: 'sending' })
    try {
      const res = await api.proposeSoftware({
        name,
        vendor,
        category_slug: category,
        other_names: otherNames.split(',').map(s => s.trim()).filter(s => s.length >= 2).slice(0, 5),
        app_ids: apps.map(a => a.id),
      })
      setState({ kind: 'sent', slug: res.slug })
    } catch (err) {
      if (err.code === 'exists') setState({ kind: 'exists', software: err.software })
      else if (err.code === 'daily_limit') setState({ kind: 'limit' })
      else setState({ kind: 'error' })
    }
  }

  return (
    <div className="alts container sw-page">
      <Link to="/alternatives" className="alt-back"><IconArrowLeft /> {tr(locale, 'Phần mềm thay thế', 'Alternatives')}</Link>
      <h1 className="sw-title">{tr(locale, 'Đề xuất phần mềm', 'Propose a program')}</h1>
      <p className="alts-lead">
        {tr(locale,
          'Phần mềm Windows hoặc macOS mà bạn muốn tìm app thay thế trên Linux. Người kiểm duyệt xem tên trước khi nó hiện trong danh sách.',
          'A Windows or macOS program you want a Linux alternative for. A moderator reads the name before it shows in the list.')}
      </p>

      {!canContribute && <ContributeNotice action={tr(locale, 'đề xuất', 'propose programs')} />}

      {state.kind === 'sent' ? (
        <div className="alt-notice">
          <p>{tr(locale, 'Đã gửi. Cảm ơn bạn!', 'Sent. Thank you!')}</p>
          <p>
            <Link to={`/alternatives/${state.slug}`}>{tr(locale, 'Xem trang của phần mềm', 'See its page')}</Link>
            {tr(locale, ' (chỉ bạn thấy cho tới khi được duyệt).', ' (only you can see it until it is approved).')}
          </p>
        </div>
      ) : canContribute && (
        <form className="propose-form" onSubmit={submit}>
          <div className="input-group">
            <label htmlFor="p-name">{tr(locale, 'Tên phần mềm', 'Name')}</label>
            <input id="p-name" className="input" value={name} onChange={e => setName(e.target.value)} maxLength={80} required minLength={2} />
          </div>
          <div className="propose-two">
            <div className="input-group">
              <label htmlFor="p-vendor">{tr(locale, 'Hãng làm ra (nếu biết)', 'Maker (if known)')}</label>
              <input id="p-vendor" className="input" value={vendor} onChange={e => setVendor(e.target.value)} maxLength={60} />
            </div>
            <div className="input-group">
              <label htmlFor="p-cat">{tr(locale, 'Nhóm', 'Category')}</label>
              <select id="p-cat" className="input" value={category} onChange={e => setCategory(e.target.value)}>
                <option value="">{tr(locale, 'Chưa chọn', 'Not chosen')}</option>
                {categories.map(c => <option key={c.slug} value={c.slug}>{locale === 'vi' ? c.name_vi : c.name_en}</option>)}
              </select>
            </div>
          </div>
          <div className="input-group">
            <label htmlFor="p-names">{tr(locale, 'Tên gọi khác, cách nhau bằng dấu phẩy', 'Other names, separated by commas')}</label>
            <input id="p-names" className="input" value={otherNames} onChange={e => setOtherNames(e.target.value)} placeholder={tr(locale, 'Ví dụ: HTKK, Hỗ trợ kê khai thuế', 'For example: HTKK, tax return helper')} />
          </div>
          <div className="input-group">
            <span className="propose-label">{tr(locale, 'App Linux thay được (không bắt buộc, tối đa 5)', 'Linux apps that replace it (optional, up to 5)')}</span>
            {apps.length > 0 && (
              <ul className="propose-apps">
                {apps.map(app => (
                  <li key={app.id}>
                    <AppIcon app={app} size={24} /> {app.name}
                    <button type="button" className="alt-link-btn" aria-label={tr(locale, `Bỏ ${app.name}`, `Remove ${app.name}`)} onClick={() => setApps(apps.filter(a => a.id !== app.id))}><IconX /></button>
                  </li>
                ))}
              </ul>
            )}
            {apps.length < 5 && <AppPicker onPick={app => setApps([...apps, app])} exclude={apps.map(a => a.id)} />}
          </div>
          <div className="propose-actions">
            <button type="submit" className="btn btn-primary" disabled={name.trim().length < 2 || state.kind === 'sending'}>
              {tr(locale, 'Gửi đề xuất', 'Send')}
            </button>
            {state.kind === 'exists' && (
              <span>
                {tr(locale, 'Đã có trong danh sách: ', 'Already listed: ')}
                <Link to={`/alternatives/${state.software.slug}`}>{state.software.name}</Link>
              </span>
            )}
            {state.kind === 'limit' && <span className="alt-muted">{tr(locale, 'Hôm nay bạn đã đề xuất nhiều rồi, mai gửi tiếp nhé.', 'That is enough for today; try tomorrow.')}</span>}
            {state.kind === 'error' && <span className="alt-muted">{tr(locale, 'Chưa gửi được, thử lại sau.', 'Could not send; try again later.')}</span>}
          </div>
        </form>
      )}
    </div>
  )
}
