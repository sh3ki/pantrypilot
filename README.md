# PantryPilot

> A smart grocery and pantry management app that eliminates food waste and forgotten purchases.

---

## Overview

PantryPilot helps households manage their pantry inventory, plan shopping lists, and track expiry dates. Users scan barcodes to add items, get low-stock and expiry alerts, and generate smart shopping lists based on what's running low or missing from saved recipes.

---

## Problem

Households routinely over-buy, forget what they already have, and let food expire. Without a live view of pantry contents, grocery shopping is imprecise and waste accumulates — both food and money.

---

## Solution

PantryPilot turns pantry management into a quick mobile habit. Add items via barcode scan or manual entry, set expiry dates, and let the app remind you when to replenish or use something up. Shopping lists build themselves from low-stock thresholds.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | React Native 0.74 (TypeScript) + Expo SDK 51 |
| Auth | Supabase Auth (email + Google OAuth) |
| Database | Supabase PostgreSQL |
| Edge Logic | Supabase Edge Functions (Deno) |
| Storage | Supabase Storage (product images) |
| Barcode Scan | expo-barcode-scanner + Open Food Facts API |
| Notifications | Notifee (local, background-capable) |
| State | TanStack Query + Zustand |
| Navigation | Expo Router v3 |
| UI | NativeWind |

---

## Features

**Core**
- Pantry inventory list with item name, category, quantity, unit, and expiry date
- Barcode scanner: scans EAN/UPC barcodes and auto-fills product name and image via Open Food Facts API
- Manual item entry with category picker and custom units
- Shopping list: add items manually or auto-generate from low-stock rules
- Check off shopping list items and optionally add directly to pantry on checkout
- Multi-household support: invite family members to share a pantry

**Backend & Infrastructure**
- Supabase Auth manages user registration, login, and session refresh; household invite flow uses Supabase Auth email invites
- Supabase PostgreSQL schema: `households`, `pantry_items`, `shopping_lists`, `list_items`, `household_members` — all scoped with Row Level Security using `household_id` membership check
- Supabase Edge Function `expiry-checker`: Supabase cron runs nightly, queries items expiring within 3 days, writes a daily notification payload to a `pending_notifications` table consumed by the client on next open
- Supabase Edge Function `low-stock-trigger`: fires on UPDATE to `pantry_items.quantity` — if quantity drops below `reorder_threshold`, auto-inserts the item to the household's active shopping list
- Supabase Storage holds product images from barcode lookups; images deduped by barcode hash
- Open Food Facts API called server-side in the barcode Edge Function to avoid CORS and rate-limit issues on the client
- Notifee schedules foreground and background local notifications for expiry and restock alerts

**Household & Sharing**
- Invite by email: generates an invite token stored in Supabase, redeemed on accept
- Shared pantry: all household members see the same live inventory via TanStack Query polling
- Member permission roles: Owner and Member (Owner can remove members and delete the household)

**UX & Offline**
- Offline read: TanStack Query cache persisted to MMKV for pantry and shopping list data
- Writes queued in Zustand offline queue and flushed when connectivity restores
- Category-based pantry filter and search by item name
- Expiry visual: items expiring within 3 days highlighted in amber, expired in red

---

## Challenges

- Reliably scheduling nightly expiry checks on iOS where background execution is restricted
- Deduplicating Open Food Facts results for the same product from different regional barcode databases
- Handling household real-time sync when multiple members shop and check off items simultaneously

---

## Screenshots

_Pantry · Scanner · Shopping List · Household Settings_
