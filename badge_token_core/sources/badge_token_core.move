module badge_token_core::token_contract;

// Struct and Constants
// WKT - The main token type for Workshop Token as a fungible token type.
// WorkshopBadge - NFT badge struct containing recipient, minting timestamp, workshop ID, and metadata URL.
// Faucet - Main contract state storing treasury, admin address, claims, coupons, issued badges, auto badge config, and redemption tracking.

// Events
// TokensClaimed - Emitted on daily or coupon token claim.
// ClaimStatus - Emitted for claim status checks.
// BadgeMinted - Emitted when a badge NFT is minted.
// BadgeRedeemed - Emitted when a badge is redeemed (burned for tokens).
// PaymentMade - Emitted for peer-to-peer payments.

// Error Codes
// EAlreadyClaimed - User has already claimed tokens for the day
// EInvalidCoupon - Coupon code does not exist or is invalid
// ECouponAlreadyUsed - Coupon has already been redeemed by the user
// ENotAdmin - Caller is not the admin, unauthorized action
// ENoBadge - Badge does not belong to caller or is missing
// EAlreadyRedeemed - Badge already redeemed once by the user
// EInsufficientBalance - Insufficient WKT token balance to make payment