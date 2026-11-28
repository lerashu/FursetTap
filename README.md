# FürsətTap

FürsətTap is a SwiftUI iOS app for discovering source-linked discounts and local offers in Baku. The app interface supports Azerbaijani, English, Russian, and Turkish, and follows the iPhone language by default.

## Features

- Browse offers by category and district, search, filter, and sort by discount.
- Open offer details with venue information, source link, directions, calling, and sharing.
- View geocoded venue pins on an interactive map.
- Save favorite offers and edit a device-local profile name.
- Refresh the public TələbəSən offer page on app launch, when returning to the foreground, or manually.
- Set local reminders and opt in to notifications after a refresh finds changed offers.
- Rate venues, write reviews, and report offers that may no longer be valid.
- Switch between system, light, and dark appearance.
- See clearly labeled sponsored placement packages using StoreKit.

## Requirements

- Xcode with an iOS SDK compatible with the project deployment target.
- An iPhone running a compatible iOS version, or an iOS Simulator.
- An Apple Developer account/team selected in Xcode for installing on a physical iPhone.

## Run on iPhone

1. Open `FursetTap.xcodeproj` in Xcode.
2. Connect and select your iPhone.
3. Under **Signing & Capabilities**, select your Apple Developer team.
4. Select the `FursetTap` scheme and press **Run**.

The shared scheme references `FursetTap.storekit` for local StoreKit testing. Its product prices are test values, not real charges.

## Offer sources and limitations

The starter student-discount list is based on the public [TələbəSən discounts page](https://telebesen.com/endirimler/). On refresh, the app attempts to parse eligible headings from that public HTML page. This is not an official provider API, and page changes can affect parsing. Venue terms may change; confirm eligibility and conditions with the venue before relying on an offer. DırDır Anticafe information links to its [official website](https://www.dirdir.az/).

Reviews, ratings, and outdated-offer reports are currently stored on the device only. They are not shared with other users or sent to the app owner. A server-backed database, user identity, moderation, and abuse reporting are needed for a community-wide review system.

Offer suggestions and paid sponsor applications currently open the system share sheet; submissions are not automatically delivered to the app owner. Before launch, configure real StoreKit products and prices in App Store Connect, validate purchases on a backend, and connect an intake destination for submissions. The included StoreKit configuration is only for Xcode testing.

## Privacy and repository access

This project is intended to be distributed as a **private GitHub repository**. No open-source license is included; all rights are reserved by the project owner. A private repository restricts access to explicitly authorized GitHub accounts, but does not prevent an authorized collaborator from copying files. Avoid adding signing credentials, API secrets, personal data, or provisioning profiles to Git history.
