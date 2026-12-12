import { Routes, Route } from 'react-router-dom'
import Layout from './components/layout/Layout'
import Home from './pages/Home'
import Browse from './pages/Browse'
import AppDetail from './pages/AppDetail'
import SubmitApp from './pages/SubmitApp'
import Login from './pages/Login'
import LoginDone from './pages/LoginDone'
import MovedToVnlf from './pages/MovedToVnlf'
import Profile from './pages/Profile'
import Alternatives from './pages/Alternatives'
import SoftwareDetail from './pages/SoftwareDetail'
import ProposeSoftware from './pages/ProposeSoftware'
import CommunityHelp, { HelpRequest } from './pages/CommunityHelp'
import Moderation from './pages/Moderation'

export default function App() {
  return (
    <Layout>
      <Routes>
        <Route path="/" element={<Home />} />
        <Route path="/alternatives" element={<Alternatives />} />
        <Route path="/alternatives/new" element={<ProposeSoftware />} />
        <Route path="/alternatives/:slug" element={<SoftwareDetail />} />
        <Route path="/community-help" element={<CommunityHelp />} />
        <Route path="/community-help/:id" element={<HelpRequest />} />
        <Route path="/moderation" element={<Moderation />} />
        <Route path="/verify" element={<MovedToVnlf page="account" />} />
        <Route path="/browse" element={<Browse />} />
        <Route path="/app/:slug" element={<AppDetail />} />
        <Route path="/submit" element={<SubmitApp />} />
        <Route path="/login" element={<Login />} />
        <Route path="/login/done" element={<LoginDone />} />
        <Route path="/register" element={<MovedToVnlf page="register" />} />
        <Route path="/forgot-password" element={<MovedToVnlf page="forgot" />} />
        <Route path="/reset-password" element={<MovedToVnlf page="account" />} />
        <Route path="/profile" element={<Profile />} />
      </Routes>
    </Layout>
  )
}
