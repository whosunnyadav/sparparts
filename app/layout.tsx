import type { Metadata } from 'next'
import { Inter } from 'next/font/google'
import './globals.css'
import { Header } from '@/components/layout/header'
import { Footer } from '@/components/layout/footer'
import { CartSheet } from '@/components/cart/cart-sheet'
import { Toaster } from 'react-hot-toast'
import { ReactQueryProvider } from '@/components/providers/query-provider'

const inter = Inter({ subsets: ['latin'] })

export const metadata: Metadata = {
  title: {
    default: 'SpareParts — Genuine Two-Wheeler Spare Parts in India',
    template: '%s | SpareParts',
  },
  description:
    'Buy genuine two-wheeler spare parts for Hero, Honda, Bajaj, TVS, Yamaha, Suzuki and Royal Enfield at the best prices. Free delivery above ₹499.',
  keywords: [
    'two wheeler spare parts',
    'motorcycle parts India',
    'bike parts online',
    'Hero spare parts',
    'Honda parts',
    'Bajaj parts',
    'TVS parts',
  ],
  openGraph: {
    title: 'SpareParts — Genuine Two-Wheeler Spare Parts',
    description: 'Buy genuine two-wheeler spare parts at the best prices in India.',
    type: 'website',
    locale: 'en_IN',
  },
}

export default function RootLayout({
  children,
}: {
  children: React.ReactNode
}) {
  return (
    <html lang="en">
      <body className={inter.className}>
        <ReactQueryProvider>
          <Header />
          <main className="min-h-screen">{children}</main>
          <Footer />
          <CartSheet />
          <Toaster
            position="bottom-right"
            toastOptions={{
              duration: 3000,
              style: {
                borderRadius: '10px',
                background: '#1f2937',
                color: '#fff',
              },
            }}
          />
        </ReactQueryProvider>
      </body>
    </html>
  )
}
