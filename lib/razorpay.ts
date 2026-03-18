import crypto from 'crypto'

/**
 * Create a Razorpay order via the REST API (no SDK needed server-side).
 * Amount must be in PAISE (₹1 = 100 paise).
 */
export async function createRazorpayOrder(params: {
  amount: number       // in paise
  currency?: string
  receipt: string
  notes?: Record<string, string>
}) {
  const keyId = process.env.RAZORPAY_KEY_ID!
  const keySecret = process.env.RAZORPAY_KEY_SECRET!

  const body = {
    amount: params.amount,
    currency: params.currency ?? 'INR',
    receipt: params.receipt,
    notes: params.notes ?? {},
  }

  const credentials = Buffer.from(`${keyId}:${keySecret}`).toString('base64')

  const res = await fetch('https://api.razorpay.com/v1/orders', {
    method: 'POST',
    headers: {
      Authorization: `Basic ${credentials}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify(body),
  })

  if (!res.ok) {
    const err = await res.json()
    throw new Error(err?.error?.description ?? 'Failed to create Razorpay order')
  }

  return res.json() as Promise<{
    id: string
    amount: number
    currency: string
    receipt: string
    status: string
  }>
}

/**
 * Verify Razorpay payment signature (HMAC SHA256).
 * Call this server-side before writing to the DB.
 */
export function verifyRazorpaySignature(params: {
  razorpay_order_id: string
  razorpay_payment_id: string
  razorpay_signature: string
}): boolean {
  const keySecret = process.env.RAZORPAY_KEY_SECRET!
  const payload = `${params.razorpay_order_id}|${params.razorpay_payment_id}`
  const expected = crypto
    .createHmac('sha256', keySecret)
    .update(payload)
    .digest('hex')
  return crypto.timingSafeEqual(
    Buffer.from(expected, 'hex'),
    Buffer.from(params.razorpay_signature, 'hex')
  )
}

/**
 * Verify Razorpay webhook signature.
 */
export function verifyWebhookSignature(body: string, signature: string): boolean {
  const secret = process.env.RAZORPAY_WEBHOOK_SECRET ?? ''
  const expected = crypto
    .createHmac('sha256', secret)
    .update(body)
    .digest('hex')
  return expected === signature
}
