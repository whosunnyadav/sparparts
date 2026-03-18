import Link from 'next/link'
import { Truck, ShieldCheck, CreditCard, Phone } from 'lucide-react'

export function Footer() {
  return (
    <footer className="bg-gray-900 text-gray-300">
      {/* Trust badges */}
      <div className="border-b border-gray-800">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
          <div className="grid grid-cols-2 md:grid-cols-4 gap-6 text-center">
            {[
              { icon: Truck, title: 'Free Delivery', sub: 'On orders above ₹499' },
              { icon: ShieldCheck, title: 'Genuine Parts', sub: '100% authentic parts' },
              { icon: CreditCard, title: 'Secure Payment', sub: 'UPI, cards, net banking' },
              { icon: Phone, title: '24/7 Support', sub: 'Call +91 98765 43210' },
            ].map(({ icon: Icon, title, sub }) => (
              <div key={title} className="flex flex-col items-center gap-2">
                <div className="w-12 h-12 rounded-full bg-brand-500/10 flex items-center justify-center">
                  <Icon className="text-brand-400" size={22} />
                </div>
                <div>
                  <p className="font-semibold text-white text-sm">{title}</p>
                  <p className="text-xs text-gray-400">{sub}</p>
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>

      {/* Main footer */}
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <div className="grid grid-cols-2 md:grid-cols-4 gap-8">
          {/* Brand */}
          <div className="col-span-2 md:col-span-1">
            <Link href="/" className="text-xl font-bold text-white">
              Spare<span className="text-brand-400">Parts</span>
            </Link>
            <p className="mt-3 text-sm text-gray-400 leading-relaxed">
              India&apos;s trusted online marketplace for genuine two-wheeler spare parts.
              Serving Hero, Honda, Bajaj, TVS, Yamaha, Suzuki and Royal Enfield owners.
            </p>
          </div>

          {/* Shop */}
          <div>
            <h3 className="font-semibold text-white mb-4">Shop</h3>
            <ul className="space-y-2 text-sm">
              {[
                ['All Parts', '/products'],
                ['Brakes', '/products?category=brakes'],
                ['Engine Parts', '/products?category=engine'],
                ['Oils & Lubricants', '/products?category=oils-lubricants'],
                ['Electrical', '/products?category=electrical'],
                ['Tyres', '/products?category=tyres'],
              ].map(([label, href]) => (
                <li key={href}>
                  <Link href={href} className="hover:text-white transition-colors">
                    {label}
                  </Link>
                </li>
              ))}
            </ul>
          </div>

          {/* Brands */}
          <div>
            <h3 className="font-semibold text-white mb-4">Brands</h3>
            <ul className="space-y-2 text-sm">
              {['Hero', 'Honda', 'Bajaj', 'TVS', 'Yamaha', 'Suzuki', 'Royal Enfield'].map(
                (brand) => (
                  <li key={brand}>
                    <Link
                      href={`/products?brand=${brand}`}
                      className="hover:text-white transition-colors"
                    >
                      {brand}
                    </Link>
                  </li>
                )
              )}
            </ul>
          </div>

          {/* Help */}
          <div>
            <h3 className="font-semibold text-white mb-4">Help</h3>
            <ul className="space-y-2 text-sm">
              {[
                ['My Orders', '/orders'],
                ['Track Order', '/orders'],
                ['Return Policy', '#'],
                ['Privacy Policy', '#'],
                ['Terms of Service', '#'],
                ['Contact Us', '#'],
              ].map(([label, href]) => (
                <li key={label}>
                  <Link href={href} className="hover:text-white transition-colors">
                    {label}
                  </Link>
                </li>
              ))}
            </ul>
          </div>
        </div>
      </div>

      {/* Bottom bar */}
      <div className="border-t border-gray-800">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4 flex flex-col md:flex-row items-center justify-between gap-2 text-xs text-gray-500">
          <p>© {new Date().getFullYear()} SpareParts. All rights reserved.</p>
          <p>Made in India 🇮🇳 for Indian riders</p>
        </div>
      </div>
    </footer>
  )
}
