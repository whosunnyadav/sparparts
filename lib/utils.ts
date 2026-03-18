import { clsx, type ClassValue } from 'clsx'
import { twMerge } from 'tailwind-merge'

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs))
}

/**
 * Format number as Indian Rupees with en-IN locale
 * e.g. 129999 → ₹1,29,999
 */
export function formatINR(amount: number): string {
  return new Intl.NumberFormat('en-IN', {
    style: 'currency',
    currency: 'INR',
    minimumFractionDigits: 0,
    maximumFractionDigits: 0,
  }).format(amount)
}

/**
 * Calculate discount percentage from MRP and selling price
 */
export function discountPercent(mrp: number, price: number): number {
  if (!mrp || mrp <= price) return 0
  return Math.round(((mrp - price) / mrp) * 100)
}

/**
 * Generate a URL-friendly slug from a string
 */
export function slugify(text: string): string {
  return text
    .toLowerCase()
    .trim()
    .replace(/[^\w\s-]/g, '')
    .replace(/[\s_-]+/g, '-')
    .replace(/^-+|-+$/g, '')
}

/**
 * Generate a product slug from name and short id
 */
export function productSlug(name: string, id: string): string {
  return `${slugify(name)}-${id.slice(0, 8)}`
}

/**
 * Parse product slug to get the id suffix
 */
export function slugToIdSuffix(slug: string): string {
  const parts = slug.split('-')
  return parts[parts.length - 1]
}

/**
 * Shipping fee logic: free above ₹499, else ₹49
 */
export function shippingFee(subtotal: number): number {
  return subtotal >= 499 ? 0 : 49
}

/**
 * Format a date to Indian locale string
 */
export function formatDate(dateStr: string): string {
  return new Date(dateStr).toLocaleDateString('en-IN', {
    day: '2-digit',
    month: 'short',
    year: 'numeric',
  })
}

/**
 * Truncate text to n characters
 */
export function truncate(text: string, n: number): string {
  return text.length > n ? text.slice(0, n) + '…' : text
}

/**
 * Generate order number like SP-2024-00001
 */
export function generateOrderNumber(seq: number): string {
  const year = new Date().getFullYear()
  return `SP-${year}-${String(seq).padStart(5, '0')}`
}

/**
 * Check if a value is a valid Indian phone number
 */
export function isValidIndianPhone(phone: string): boolean {
  return /^[6-9]\d{9}$/.test(phone.replace(/\s/g, ''))
}

/**
 * Check if a value is a valid Indian pincode
 */
export function isValidPincode(pincode: string): boolean {
  return /^[1-9][0-9]{5}$/.test(pincode)
}
