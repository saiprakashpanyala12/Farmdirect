export type UserRole = 'customer' | 'farmer' | 'business' | 'admin'
export type BusinessType =
  | 'restaurant' | 'hotel' | 'retailer' | 'grocery_store'
  | 'wholesaler' | 'distributor' | 'food_processor' | 'other'
export type OrganicStatus =
  | 'certified_organic' | 'certification_pending' | 'farmer_declared_organic'
  | 'conventional' | 'not_disclosed'
export type PesticideStatus =
  | 'none_used' | 'natural_only' | 'minimal_use' | 'standard_use' | 'used' | 'not_disclosed'
export type HarvestStatus = 'planned' | 'growing' | 'harvested' | 'cancelled'
export type ExpenseCategory =
  | 'seeds' | 'fertilizers' | 'pesticides' | 'labour' | 'irrigation'
  | 'packaging' | 'transportation' | 'equipment' | 'maintenance' | 'other'
export type ProductUnit = 'kg' | 'g' | 'piece' | 'litre' | 'ml' | 'bundle' | 'dozen' | 'quintal'

export interface Profile {
  id: string
  email: string
  full_name: string
  phone?: string | null
  avatar_url?: string | null
  role: UserRole
  business_type?: BusinessType | null
  business_name?: string | null
  is_verified: boolean
  created_at: string
  updated_at?: string
}

export interface BulkPriceTier {
  min_qty: number
  price_per_unit: number
  label: string
}

export interface Category {
  id: string
  name: string
  slug: string
  description?: string | null
  image_url?: string | null
  sort_order?: number
  is_active?: boolean
}

export interface Farm {
  id: string
  farmer_id: string
  name: string
  description?: string
  village?: string | null
  district?: string | null
  state: string
  pincode?: string | null
  trust_score?: number | null
  avg_rating?: number | null
  total_orders?: number
  area_acres?: number | null
  crops_grown?: string[]
  certifications?: string[]
  profile_image_url?: string | null
  cover_image_url?: string | null
  verification_status?: 'not_submitted' | 'pending' | 'approved' | 'rejected' | 'expired' | 'resubmit'
  farming_methods?: string
  inputs_disclosure?: string
  certification_notes?: string
  created_at: string
  updated_at?: string
  farmer?: Profile
}

export interface Product {
  id: string
  farmer_id: string
  farm_id: string
  category_id: string
  name: string
  description: string
  price_per_unit: number
  unit: ProductUnit
  quantity_available: number
  quantity_reserved?: number
  min_order_qty: number
  max_order_qty?: number | null
  grade?: 'a' | 'b' | 'c' | 'A' | 'B' | 'C' | 'premium' | null
  harvest_date?: string | null
  is_seasonal: boolean
  is_surplus: boolean
  surplus_price_per_unit?: number | null
  surplus_available_until?: string | null
  organic_status: OrganicStatus
  pesticide_status: PesticideStatus
  farming_method?: string | null
  images: string[]
  bulk_price_tiers?: BulkPriceTier[] | null
  is_active: boolean
  is_archived?: boolean
  avg_rating: number
  review_count: number
  sold_count?: number
  created_at: string
  updated_at?: string
  category?: Category | null
  farm?: Farm | null
  farmer?: Profile | null
}

export interface Order {
  id: string
  order_number: string
  customer_id: string
  total_amount: number
  delivery_charge: number
  platform_fee?: number
  discount_amount?: number
  status: 'pending' | 'confirmed' | 'preparing' | 'ready' | 'shipped' | 'delivered' | 'cancelled' | 'refund_requested' | 'refunded'
  payment_status: 'pending' | 'paid' | 'failed' | 'refunded'
  payment_method?: string
  payment_reference?: string | null
  delivery_address: {
    fullName: string
    phone: string
    address: string
    city: string
    state: string
    pincode: string
    deliveryNote?: string
  }
  delivery_slot?: string | null
  notes?: string | null
  created_at: string
  updated_at?: string
}

export interface OrderItem {
  id: string
  order_id: string
  product_id: string
  farmer_id: string
  product_name: string
  product_image?: string | null
  unit: ProductUnit
  quantity: number
  unit_price: number
  total_price: number
  status: Order['status']
  created_at: string
}

export interface CustomerAddress {
  id: string
  user_id: string
  label: string
  recipient_name: string
  phone: string
  address_line1: string
  address_line2: string
  locality: string
  city: string
  state: string
  pincode: string
  delivery_note: string
  is_default: boolean
  created_at: string
  updated_at: string
}

export interface CustomerNotification {
  id: string
  user_id: string
  type: string
  title: string
  body: string
  data: Record<string, unknown>
  is_read: boolean
  created_at: string
}

export interface QuotationRequest {
  id: string
  buyer_id: string
  farmer_id: string
  product_id: string
  requested_quantity: number
  message: string
  status: 'requested' | 'quoted' | 'declined' | 'cancelled'
  quoted_unit_price: number | null
  farmer_response: string | null
  created_at: string
  updated_at: string
  product?: Pick<Product, 'id' | 'name' | 'unit'> | null
}

export interface FarmerExpense {
  id: string
  farmer_id: string
  product_id: string | null
  expense_date: string
  category: ExpenseCategory
  amount: number
  notes: string
  created_at: string
  updated_at: string
  product?: Pick<Product, 'id' | 'name'> | null
}

export interface HarvestEntry {
  id: string
  farmer_id: string
  product_id: string | null
  crop_name: string
  planting_date: string | null
  expected_harvest_date: string | null
  expected_quantity: number | null
  actual_harvest_date: string | null
  actual_quantity: number | null
  unit: ProductUnit
  status: HarvestStatus
  notes: string
  created_at: string
  updated_at: string
  product?: Pick<Product, 'id' | 'name'> | null
}

export interface HarvestAnnouncement {
  id: string
  farmer_id: string
  farm_id: string
  product_name: string
  category_id: string
  description: string
  expected_harvest_date: string
  estimated_quantity: number
  unit: ProductUnit
  expected_price_min: number
  expected_price_max: number
  is_pre_order_open: boolean
  status: 'upcoming' | 'accepting_preorders' | 'harvested'
  created_at: string
  farmer?: Profile
  farm: Farm
}

export interface Testimonial {
  id: string
  name: string
  role: string
  avatar: string
  body: string
  rating: number
}
