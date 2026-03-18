import Link from 'next/link'
import Image from 'next/image'
import { ArrowRight, Wrench, Zap, Shield, Star } from 'lucide-react'
import { createClient } from '@/lib/supabase/server'
import { ProductCard } from '@/components/products/product-card'
import { Button } from '@/components/ui/button'
import type { Product, Category } from '@/types'

const CATEGORY_ICONS: Record<string, string> = {
  brakes: '🛞',
  engine: '⚙️',
  'oils-lubricants': '🛢️',
  filters: '🔧',
  electrical: '⚡',
  clutch: '🔩',
  suspension: '🏍️',
  'chain-sprocket': '⛓️',
  'body-parts': '🪟',
  accessories: '🎒',
  tyres: '🔘',
  transmission: '⚙️',
  'fuel-system': '⛽',
  exhaust: '💨',
  cooling: '❄️',
}

export default async function HomePage() {
  const supabase = createClient()

  const [{ data: categories }, { data: featuredProducts }] = await Promise.all([
    supabase.from('categories').select('*').order('name'),
    supabase
      .from('products')
      .select('*, categories(id, name, slug)')
      .eq('is_featured', true)
      .eq('is_active', true)
      .limit(8),
  ])

  return (
    <div className="min-h-screen">
      {/* HERO */}
      <section className="relative bg-gradient-to-br from-gray-900 via-gray-800 to-brand-900 text-white overflow-hidden">
        <div className="absolute inset-0 opacity-10">
          <div className="absolute inset-0 bg-[radial-gradient(ellipse_at_top_right,_var(--tw-gradient-stops))] from-brand-400 via-transparent to-transparent" />
        </div>
        <div className="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-20 md:py-28">
          <div className="max-w-2xl">
            <div className="inline-flex items-center gap-2 bg-brand-500/20 text-brand-300 rounded-full px-4 py-1.5 text-sm font-medium mb-6">
              <Zap size={14} />
              India&apos;s Largest Two-Wheeler Parts Store
            </div>
            <h1 className="text-4xl md:text-5xl lg:text-6xl font-bold leading-tight">
              Genuine Parts for
              <span className="text-brand-400"> Every Ride</span>
            </h1>
            <p className="mt-4 text-lg text-gray-300 max-w-lg">
              Shop 100+ genuine spare parts for Hero, Honda, Bajaj, TVS, Yamaha,
              Suzuki and Royal Enfield bikes. Free delivery above ₹499.
            </p>
            <div className="mt-8 flex flex-wrap gap-3">
              <Button size="lg" asChild className="bg-brand-500 hover:bg-brand-600 text-white">
                <Link href="/products">
                  Shop Now <ArrowRight size={18} />
                </Link>
              </Button>
              <Button size="lg" variant="outline" asChild
                className="border-white/30 text-white hover:bg-white/10 bg-transparent">
                <Link href="/products?category=engine">Engine Parts</Link>
              </Button>
            </div>
            {/* Trust signals */}
            <div className="mt-10 flex flex-wrap gap-6 text-sm text-gray-400">
              {[
                ['🚚', 'Free delivery >₹499'],
                ['✅', 'Genuine parts only'],
                ['💳', 'UPI & COD accepted'],
                ['↩️', '7-day returns'],
              ].map(([icon, text]) => (
                <span key={text} className="flex items-center gap-1.5">
                  {icon} {text}
                </span>
              ))}
            </div>
          </div>
        </div>
      </section>

      {/* CATEGORY GRID */}
      <section className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-14">
        <div className="flex items-center justify-between mb-8">
          <div>
            <h2 className="text-2xl font-bold text-gray-900">Shop by Category</h2>
            <p className="text-gray-500 mt-1 text-sm">Find parts by what you need</p>
          </div>
          <Link
            href="/products"
            className="text-brand-600 text-sm font-medium flex items-center gap-1 hover:gap-2 transition-all"
          >
            View all <ArrowRight size={16} />
          </Link>
        </div>
        <div className="grid grid-cols-3 sm:grid-cols-4 md:grid-cols-5 lg:grid-cols-5 gap-3 md:gap-4">
          {(categories ?? []).map((cat: Category) => (
            <Link
              key={cat.id}
              href={`/products?category=${cat.slug}`}
              className="group flex flex-col items-center gap-2 p-3 md:p-4 bg-white rounded-xl border border-gray-100 hover:border-brand-200 hover:shadow-md transition-all text-center"
            >
              <div className="w-12 h-12 rounded-full bg-brand-50 flex items-center justify-center text-2xl group-hover:bg-brand-100 transition-colors">
                {CATEGORY_ICONS[cat.slug] ?? '🔧'}
              </div>
              <span className="text-xs font-medium text-gray-700 group-hover:text-brand-600 leading-tight">
                {cat.name}
              </span>
            </Link>
          ))}
        </div>
      </section>

      {/* FEATURED PRODUCTS */}
      <section className="bg-white py-14">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="flex items-center justify-between mb-8">
            <div>
              <h2 className="text-2xl font-bold text-gray-900">Featured Products</h2>
              <p className="text-gray-500 mt-1 text-sm">Best sellers and top-rated parts</p>
            </div>
            <Link
              href="/products"
              className="text-brand-600 text-sm font-medium flex items-center gap-1 hover:gap-2 transition-all"
            >
              See all <ArrowRight size={16} />
            </Link>
          </div>
          {featuredProducts && featuredProducts.length > 0 ? (
            <div className="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4">
              {featuredProducts.map((p) => (
                <ProductCard key={p.id} product={p as Product} />
              ))}
            </div>
          ) : (
            <p className="text-gray-400 text-center py-12">No featured products yet.</p>
          )}
        </div>
      </section>

      {/* BRAND LOGOS */}
      <section className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-14">
        <h2 className="text-center text-2xl font-bold text-gray-900 mb-2">
          Compatible With All Major Brands
        </h2>
        <p className="text-center text-gray-500 mb-10 text-sm">
          Parts available for India&apos;s most popular two-wheelers
        </p>
        <div className="flex flex-wrap justify-center gap-4 md:gap-6">
          {[
            { name: 'Hero', color: 'bg-red-50 text-red-700 border-red-100' },
            { name: 'Honda', color: 'bg-red-50 text-red-700 border-red-100' },
            { name: 'Bajaj', color: 'bg-blue-50 text-blue-700 border-blue-100' },
            { name: 'TVS', color: 'bg-yellow-50 text-yellow-700 border-yellow-100' },
            { name: 'Yamaha', color: 'bg-blue-50 text-blue-700 border-blue-100' },
            { name: 'Suzuki', color: 'bg-blue-50 text-blue-700 border-blue-100' },
            { name: 'Royal Enfield', color: 'bg-green-50 text-green-700 border-green-100' },
          ].map(({ name, color }) => (
            <Link
              key={name}
              href={`/products?brand=${encodeURIComponent(name)}`}
              className={`px-6 py-3 rounded-xl border font-semibold text-sm ${color} hover:shadow-sm transition-shadow`}
            >
              {name}
            </Link>
          ))}
        </div>
      </section>

      {/* WHY CHOOSE US */}
      <section className="bg-brand-600 text-white py-14">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <h2 className="text-center text-2xl font-bold mb-10">Why SpareParts?</h2>
          <div className="grid grid-cols-1 sm:grid-cols-3 gap-8 text-center">
            {[
              {
                icon: Shield,
                title: '100% Genuine Parts',
                desc: 'All parts are OEM quality or original brand. No counterfeit products.',
              },
              {
                icon: Zap,
                title: 'Fast Delivery',
                desc: 'Same-day dispatch for in-stock items. Pan-India delivery in 2-5 days.',
              },
              {
                icon: Wrench,
                title: 'Expert Support',
                desc: 'Our team of mechanics helps you find the right part for your bike.',
              },
            ].map(({ icon: Icon, title, desc }) => (
              <div key={title} className="flex flex-col items-center gap-3">
                <div className="w-14 h-14 rounded-full bg-white/10 flex items-center justify-center">
                  <Icon size={26} />
                </div>
                <h3 className="font-semibold text-lg">{title}</h3>
                <p className="text-brand-100 text-sm leading-relaxed">{desc}</p>
              </div>
            ))}
          </div>
        </div>
      </section>

      {/* TESTIMONIALS */}
      <section className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-14">
        <h2 className="text-center text-2xl font-bold text-gray-900 mb-2">
          What Our Customers Say
        </h2>
        <p className="text-center text-gray-500 mb-10 text-sm">
          Trusted by 50,000+ riders across India
        </p>
        <div className="grid grid-cols-1 md:grid-cols-3 gap-6">
          {[
            {
              name: 'Rahul S.',
              city: 'Pune',
              bike: 'Bajaj Pulsar 150',
              rating: 5,
              review:
                'Got genuine brake pads for my Pulsar at half the price of the local dealer. Quick delivery too!',
            },
            {
              name: 'Priya M.',
              city: 'Bengaluru',
              bike: 'Honda Activa 6G',
              rating: 5,
              review:
                'Ordered air filter and engine oil. Both arrived in 2 days. 100% genuine parts. Will order again.',
            },
            {
              name: 'Arjun K.',
              city: 'Chennai',
              bike: 'Royal Enfield Classic 350',
              rating: 4,
              review:
                'Great selection of RE parts. The chain sprocket kit is exactly OEM spec. Happy customer!',
            },
          ].map(({ name, city, bike, rating, review }) => (
            <div
              key={name}
              className="bg-white rounded-xl border border-gray-100 p-6 shadow-sm"
            >
              <div className="flex text-amber-400 mb-3">
                {Array.from({ length: rating }).map((_, i) => (
                  <Star key={i} size={16} fill="currentColor" />
                ))}
              </div>
              <p className="text-gray-600 text-sm leading-relaxed mb-4">
                &ldquo;{review}&rdquo;
              </p>
              <div>
                <p className="font-semibold text-gray-900 text-sm">{name}</p>
                <p className="text-gray-400 text-xs">
                  {city} · {bike}
                </p>
              </div>
            </div>
          ))}
        </div>
      </section>

      {/* CTA BANNER */}
      <section className="bg-gray-900 text-white py-14">
        <div className="max-w-3xl mx-auto px-4 text-center">
          <h2 className="text-3xl font-bold mb-3">Ready to fix your ride?</h2>
          <p className="text-gray-300 mb-8">
            Browse 100+ parts across 15 categories. Fast delivery. Genuine quality.
          </p>
          <Button size="lg" asChild className="bg-brand-500 hover:bg-brand-600">
            <Link href="/products">
              Shop All Parts <ArrowRight size={18} />
            </Link>
          </Button>
        </div>
      </section>
    </div>
  )
}
