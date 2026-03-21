export type UserRole = 'customer' | 'admin'

export interface Profile {
  id: string
  name: string | null
  phone: string | null
  role: UserRole
  created_at: string
}

export interface Category {
  id: string
  name: string
  slug: string
  image_url: string | null
}

export interface Product {
  id: string
  name: string
  description: string
  price: number
  mrp: number
  stock_quantity: number
  category_id: string
  brand: string
  compatible_models: string[]
  sku: string
  images: string[]
  rating: number
  review_count: number
  is_featured: boolean
  is_active: boolean
  weight_grams: number | null
  created_at: string
  slug: string
  // joined
  categories?: Category
}

export interface CartItem {
  id: string
  user_id: string
  product_id: string
  quantity: number
  created_at: string
  // joined
  products?: Product
}

export interface Address {
  id: string
  user_id: string
  name: string
  phone: string
  line1: string
  line2: string | null
  city: string
  state: string
  pincode: string
  is_default: boolean
}

export type OrderStatus =
  | 'pending'
  | 'confirmed'
  | 'processing'
  | 'shipped'
  | 'delivered'
  | 'cancelled'

export type PaymentStatus = 'pending' | 'paid' | 'failed' | 'refunded'
export type PaymentMethod = 'cod' | 'credit_card' | 'debit_card' | 'upi'

// Local cart item (client-side)
export interface LocalCartItem {
  product: Product
  quantity: number
}

export interface Order {
  id: string
  order_number: string
  customer_name: string
  customer_email: string
  customer_phone: string
  shipping_address: {
    line1: string
    line2?: string
    city: string
    state: string
    pincode: string
  }
  status: OrderStatus
  subtotal: number
  shipping_fee: number
  total: number
  payment_method: PaymentMethod
  payment_status: PaymentStatus
  notes: string | null
  created_at: string
  // joined
  order_items?: OrderItem[]
}

export interface OrderItem {
  id: string
  order_id: string
  product_id: string
  product_name: string
  product_image: string | null
  quantity: number
  unit_price: number
  subtotal: number
  // joined
  products?: Product
}

export interface Review {
  id: string
  product_id: string
  user_id: string
  rating: number
  title: string
  body: string
  is_verified_purchase: boolean
  created_at: string
  // joined
  profiles?: Pick<Profile, 'name'>
}

// Cart store types
export interface LocalCartItem {
  product: Product
  quantity: number
}

// Query / filter types
export interface ProductFilters {
  category?: string
  brand?: string
  minPrice?: number
  maxPrice?: number
  q?: string
  sort?: 'price_asc' | 'price_desc' | 'rating' | 'newest'
  page?: number
  inStock?: boolean
  model?: string
}

export interface PaginatedProducts {
  data: Product[]
  total: number
  page: number
  perPage: number
  totalPages: number
}

// Razorpay
export interface RazorpayOptions {
  key: string
  amount: number
  currency: string
  name: string
  description: string
  order_id: string
  handler: (response: RazorpayResponse) => void
  prefill?: {
    name?: string
    email?: string
    contact?: string
  }
  theme?: {
    color?: string
  }
}

export interface RazorpayResponse {
  razorpay_payment_id: string
  razorpay_order_id: string
  razorpay_signature: string
}

declare global {
  interface Window {
    Razorpay: new (options: RazorpayOptions) => {
      open: () => void
      on: (event: string, callback: (response: unknown) => void) => void
    }
  }
}
