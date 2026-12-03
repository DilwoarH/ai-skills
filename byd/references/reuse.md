# Reuse before you build

Many ideas need common functions: payments, sign-in, email, text messages, forms and address lookup.
Do not plan a new system for a common function. Use a platform or a product that already exists.
This saves time and money, and the platform team does the security, reliability and maintenance work.

Make a new component only when no existing platform meets the need. Write the reason in the Decisions section.

## How to use this list

1. In the interview, find each common function that the idea needs (area 6, Features, and area 8, Integrations).
2. For each function, find the platform in the tables below. Use the UK government table for UK public sector
   services. Use the private sector table for all other projects.
3. Tell the user which platform does the function, and what it saves. For example:
   "GOV.UK Notify can send these emails and text messages. You do not need to build or buy an email system."
4. Check that the user's organisation can use the platform. Some platforms are only for some types of organisation,
   and some are in beta. Read the platform's page before you recommend it.
5. Record each platform as a decision. The source is `Convention`. Put the custom alternative in Alternatives
   considered, with its cost.

These lists were last checked in December 2026. Products change. If you have web search, check the product before
you recommend it, and cite the page.

## UK government (central government, local government and the NHS)

The Service Standard tells teams to use common components (point 13). Spend controls and service assessments
ask why a team did not use them. See https://www.gov.uk/service-toolkit for the current list.

| Function | Platform | URL | Notes |
|---|---|---|---|
| Payments | GOV.UK Pay | https://www.payments.service.gov.uk | Card, Apple Pay, Google Pay. No PCI DSS work for the service team. |
| Email, text message and letters | GOV.UK Notify | https://www.notifications.service.gov.uk | Templates, status reports. Text messages and letters have a cost. |
| Sign-in and identity check | GOV.UK One Login | https://www.sign-in.service.gov.uk | One account for all government services. Includes identity checks. Beta. |
| Online forms | GOV.UK Forms | https://www.forms.service.gov.uk | Accessible forms without code. Beta. Check which organisations can use it. |
| Design and front end | GOV.UK Design System and GOV.UK Frontend | https://design-system.service.gov.uk | Researched, accessible components and patterns. |
| Prototypes | GOV.UK Prototype Kit | https://prototype-kit.service.gov.uk | Make prototypes for user research. |
| Buying technology and services | Digital Marketplace | https://www.digitalmarketplace.service.gov.uk | Frameworks for cloud and digital services. |
| Technology choices | Technology Code of Practice | https://www.gov.uk/guidance/the-technology-code-of-practice | The standard for government technology decisions. |
| NHS sign-in | NHS login | https://digital.nhs.uk/services/nhs-login | For health services in England. |
| NHS design | NHS digital service manual | https://service-manual.nhs.uk | Components and content style for NHS services. |

Also ask if the department or council has its own shared platforms (for example a case management system or a
hosting platform). These have priority, because the organisation already pays for them and supports them.

## Private sector and other projects

These are examples, not endorsements. Give 2 or 3 options and recommend one, with the reason.
The user's organisation can have an approved vendor already. Ask first. An approved vendor has priority.

| Function | Examples | Why not build it |
|---|---|---|
| Payments | Stripe, Adyen, PayPal. Direct Debit: GoCardless | Card data and PCI DSS compliance stay with the provider. Fraud checks and refunds are included. |
| Sign-in and accounts | Auth0, Clerk, Amazon Cognito, Microsoft Entra ID, Firebase Authentication | Password storage, multi-factor authentication and account recovery are difficult to make secure. |
| Transactional email | Postmark, Amazon SES, SendGrid | Email delivery and spam reputation need specialist work. |
| Text messages | Twilio, Vonage | Connections to mobile networks in each country. |
| Forms and surveys | Tally, Typeform, Microsoft Forms, Google Forms | Fast to start. Good for a first version or a test of the idea. |
| Scheduling and booking | Calendly, Cal.com | Calendar sync, time zones and reminders. |
| Address lookup (UK) | Ordnance Survey Places API, Loqate, getAddress.io | Accurate address data needs a licence. |
| Maps | Mapbox, Google Maps Platform, OpenStreetMap | Map data and tiles. |
| Search | Algolia, Elasticsearch, Typesense | Relevance, typo tolerance and speed. |
| Content management | WordPress, Contentful, Sanity, Strapi | Editors can change content without developers. |
| File storage | Amazon S3, Azure Blob Storage, Google Cloud Storage | Reliable storage and backups. |
| Electronic signatures | DocuSign, Adobe Acrobat Sign | Legal evidence of a signature. |
| Analytics | Plausible, Matomo, Google Analytics | Usage data for success measures. Check the privacy and cookie law. |
| Error monitoring | Sentry | Errors with the context to fix them. |
| Customer support chat | Intercom, Zendesk | Inbox, history and help articles. |

## Ask before you reject a platform

If the user wants to build a function that a platform already does, ask what the platform does not do for them.
Use the same gentle approach as "Challenge with similar products" in SKILL.md. A good reason (for example a cost
at high volume, a data location rule or a missing feature) goes in the Decisions section.
