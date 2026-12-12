import { createContext, useContext, useState, useCallback, useEffect } from 'react'

const AuthContext = createContext()

function expired(token) {
  if (!token) return false
  try {
    const part = token.split('.')[1].replace(/-/g, '+').replace(/_/g, '/')
    const { exp } = JSON.parse(atob(part))
    return typeof exp === 'number' && exp * 1000 <= Date.now()
  } catch {
    return true
  }
}

export function AuthProvider({ children }) {
  const [user, setUser] = useState(() => {
    if (typeof window !== 'undefined') {
      // A site token lasts 7 days: past that, the visitor is signed out here too, and signs in again with a click.
      if (expired(localStorage.getItem('vnlf-token'))) {
        localStorage.removeItem('vnlf-user')
        localStorage.removeItem('vnlf-token')
      }
      const saved = localStorage.getItem('vnlf-user')
      return saved ? JSON.parse(saved) : null
    }
    return null
  })

  const [token, setToken] = useState(() => {
    if (typeof window !== 'undefined') {
      return localStorage.getItem('vnlf-token') || null
    }
    return null
  })

  const login = useCallback((userData, jwtToken) => {
    setUser(userData)
    setToken(jwtToken)
    localStorage.setItem('vnlf-user', JSON.stringify(userData))
    localStorage.setItem('vnlf-token', jwtToken)
  }, [])

  const logout = useCallback(() => {
    setUser(null)
    setToken(null)
    localStorage.removeItem('vnlf-user')
    localStorage.removeItem('vnlf-token')
  }, [])

  // The API turned the token down (lib/api.js forgot it and is sending the visitor to sign in again).
  useEffect(() => {
    window.addEventListener('vnlf-signed-out', logout)
    return () => window.removeEventListener('vnlf-signed-out', logout)
  }, [logout])

  return (
    <AuthContext.Provider value={{ user, token, login, logout, isLoggedIn: !!user }}>
      {children}
    </AuthContext.Provider>
  )
}

export function useAuth() {
  const ctx = useContext(AuthContext)
  if (!ctx) throw new Error('useAuth must be inside AuthProvider')
  return ctx
}
