'use client'

import Link from 'next/link'
import { useRouter } from 'next/navigation'
import { ShoppingCart, Search, Menu, X, User, LogOut, LayoutDashboard } from 'lucide-react'
import { useState, useEffect } from 'react'
import { createClient } from '@/lib/supabase/client'
import { useCartStore } from '@/store/cart-store'
import { cn } from '@/lib/utils'
import type { Profile } from '@/types'

export function Header() {
  const router = useRouter()
  const supabase = createClient()
  const [profile, setProfile] = useState<Profile | null>(null)
  const [mobileOpen, setMobileOpen] = useState(false)
  const [searchQuery, setSearchQuery] = useState('')
  const { totalItems, toggleCart } = useCartStore()

  useEffect(() => {
    const fetchProfile = async () => {
      const { data: { user } } = await supabase.auth.getUser()
      if (!user) return
      const { data } = await supabase
        .from('profiles')
        .select('*')
        .eq('id', user.id)
        .single()
      if (data) setProfile(data as Profile)
    }
    fetchProfile()

    const { data: { subscription } } = supabase.auth.onAuthStateChange(() => {
      fetchProfile()
    })
    return () => subscription.unsubscribe()
  }, [supabase])

  const handleSearch = (e: React.FormEvent) => {
    e.preventDefault()
    if (searchQuery.trim()) {
      router.push(`/products?q=${encodeURIComponent(searchQuery.trim())}`)
    }
  }

  const handleSignOut = async () => {
    await supabase.auth.signOut()
    setProfile(null)
    router.push('/')
    router.refresh()
  }

  const cartCount = totalItems()

  return (
    <header className="sticky top-0 z-40 bg-white border-b border-gray-200 shadow-sm">
      {/* Top bar */}
      <div className="bg-brand-600 text-white text-xs text-center py-1.5 px-4">
        🚚 Free delivery on orders above ₹499 | COD available | Genuine parts guaranteed
      </div>

      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex h-16 items-center justify-between gap-4">
          {/* Logo */}
          <Link href="/" className="flex-shrink-0">
            <span className="text-xl font-bold text-brand-600">
              Spare<span className="text-gray-900">Parts</span>
            </span>
            <span className="block text-xs text-gray-500 -mt-1">Two-Wheeler Parts</span>
          </Link>

          {/* Search — desktop */}
          <form
            onSubmit={handleSearch}
            className="hidden md:flex flex-1 max-w-xl"
          >
            <div className="relative w-full">
              <input
                type="text"
                placeholder="Search parts, brands, bike models..."
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
                className="w-full h-10 pl-4 pr-10 rounded-lg border border-gray-300 text-sm focus:outline-none focus:ring-2 focus:ring-brand-500"
              />
              <button
                type="submit"
                className="absolute right-0 top-0 h-10 w-10 flex items-center justify-center text-gray-500 hover:text-brand-600"
              >
                <Search size={18} />
              </button>
            </div>
          </form>

          {/* Actions */}
          <div className="flex items-center gap-2">
            {/* Cart */}
            <button
              onClick={toggleCart}
              className="relative flex h-10 w-10 items-center justify-center rounded-lg hover:bg-gray-100"
              aria-label="Open cart"
            >
              <ShoppingCart size={20} />
              {cartCount > 0 && (
                <span className="absolute -top-1 -right-1 h-5 w-5 rounded-full bg-brand-500 text-white text-xs flex items-center justify-center font-medium">
                  {cartCount > 9 ? '9+' : cartCount}
                </span>
              )}
            </button>

            {/* User menu */}
            {profile ? (
              <div className="relative group hidden md:block">
                <button className="flex h-10 items-center gap-2 rounded-lg px-3 hover:bg-gray-100 text-sm font-medium">
                  <User size={18} />
                  <span className="max-w-[100px] truncate">
                    {profile.name?.split(' ')[0] ?? 'Account'}
                  </span>
                </button>
                <div className="absolute right-0 top-full mt-1 w-44 rounded-xl border border-gray-100 bg-white shadow-lg py-1 opacity-0 invisible group-hover:opacity-100 group-hover:visible transition-all">
                  <Link
                    href="/orders"
                    className="flex items-center gap-2 px-4 py-2 text-sm text-gray-700 hover:bg-gray-50"
                  >
                    My Orders
                  </Link>
                  {profile.role === 'admin' && (
                    <Link
                      href="/admin"
                      className="flex items-center gap-2 px-4 py-2 text-sm text-gray-700 hover:bg-gray-50"
                    >
                      <LayoutDashboard size={15} />
                      Admin
                    </Link>
                  )}
                  <hr className="my-1" />
                  <button
                    onClick={handleSignOut}
                    className="flex w-full items-center gap-2 px-4 py-2 text-sm text-red-600 hover:bg-red-50"
                  >
                    <LogOut size={15} />
                    Sign out
                  </button>
                </div>
              </div>
            ) : (
              <div className="hidden md:flex items-center gap-2">
                <Link
                  href="/login"
                  className="text-sm font-medium text-gray-700 hover:text-brand-600 px-3 py-2"
                >
                  Login
                </Link>
                <Link
                  href="/signup"
                  className="text-sm font-medium text-white bg-brand-500 hover:bg-brand-600 rounded-lg px-4 py-2"
                >
                  Sign up
                </Link>
              </div>
            )}

            {/* Mobile menu toggle */}
            <button
              onClick={() => setMobileOpen(!mobileOpen)}
              className="md:hidden flex h-10 w-10 items-center justify-center rounded-lg hover:bg-gray-100"
            >
              {mobileOpen ? <X size={20} /> : <Menu size={20} />}
            </button>
          </div>
        </div>

        {/* Nav links */}
        <nav className="hidden md:flex items-center gap-6 pb-3 text-sm font-medium text-gray-600">
          <Link href="/products" className="hover:text-brand-600">All Parts</Link>
          <Link href="/products?category=brakes" className="hover:text-brand-600">Brakes</Link>
          <Link href="/products?category=engine" className="hover:text-brand-600">Engine</Link>
          <Link href="/products?category=electrical" className="hover:text-brand-600">Electrical</Link>
          <Link href="/products?category=tyres" className="hover:text-brand-600">Tyres</Link>
          <Link href="/products?category=accessories" className="hover:text-brand-600">Accessories</Link>
        </nav>
      </div>

      {/* Mobile menu */}
      {mobileOpen && (
        <div className="md:hidden border-t border-gray-200 bg-white px-4 py-4 space-y-4">
          {/* Mobile search */}
          <form onSubmit={handleSearch}>
            <div className="relative">
              <input
                type="text"
                placeholder="Search parts..."
                value={searchQuery}
                onChange={(e) => setSearchQuery(e.target.value)}
                className="w-full h-10 pl-4 pr-10 rounded-lg border border-gray-300 text-sm focus:outline-none focus:ring-2 focus:ring-brand-500"
              />
              <button
                type="submit"
                className="absolute right-0 top-0 h-10 w-10 flex items-center justify-center text-gray-500"
              >
                <Search size={18} />
              </button>
            </div>
          </form>
          {/* Mobile nav links */}
          <div className="flex flex-col gap-3 text-sm">
            {[
              ['All Parts', '/products'],
              ['Brakes', '/products?category=brakes'],
              ['Engine', '/products?category=engine'],
              ['Electrical', '/products?category=electrical'],
              ['Tyres', '/products?category=tyres'],
              ['Accessories', '/products?category=accessories'],
            ].map(([label, href]) => (
              <Link
                key={href}
                href={href}
                className="text-gray-700 hover:text-brand-600 font-medium"
                onClick={() => setMobileOpen(false)}
              >
                {label}
              </Link>
            ))}
            {profile ? (
              <>
                <Link href="/orders" className="text-gray-700" onClick={() => setMobileOpen(false)}>My Orders</Link>
                {profile.role === 'admin' && (
                  <Link href="/admin" className="text-gray-700" onClick={() => setMobileOpen(false)}>Admin Dashboard</Link>
                )}
                <button onClick={handleSignOut} className="text-red-600 text-left">Sign out</button>
              </>
            ) : (
              <div className="flex gap-3">
                <Link href="/login" className="flex-1 text-center border border-gray-300 rounded-lg py-2 text-sm font-medium" onClick={() => setMobileOpen(false)}>Login</Link>
                <Link href="/signup" className="flex-1 text-center bg-brand-500 text-white rounded-lg py-2 text-sm font-medium" onClick={() => setMobileOpen(false)}>Sign up</Link>
              </div>
            )}
          </div>
        </div>
      )}
    </header>
  )
}
