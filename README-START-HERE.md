# Little Oven Bakery website

## Open in VS Code
1. Extract this ZIP.
2. In VS Code choose **File → Open Folder** and select this folder.
3. Install the **Live Server** extension.
4. Right-click `index.html` → **Open with Live Server**.

## Set your WhatsApp number
Open `app.js`. Replace:
`const WHATSAPP_NUMBER = "60123456789";`
with the bakery's number. For a Malaysian number, use `60` followed by the number without its first `0`. Do not include plus signs, spaces or hyphens.

The checkout prepares an order message and opens WhatsApp. The customer must press Send. The bakery must reply to confirm the order, availability, pickup/delivery and any charges.

## Update products
Edit the `products` array in `app.js`. Change names, categories, prices, descriptions and image URLs to match the real bakery menu. Categories must be `Breads`, `Pastries`, `Cakes`, or `Drinks`. Prices are sample RM amounts. Replace sample images with photos you own or have permission to use.

## Publish
For a beginner-friendly static deployment, create a Netlify account and use its manual deploy option to upload this extracted folder. Test the live link on mobile and desktop before sharing it.

## Important limitations
This starter sends orders through WhatsApp; it does not save orders in a database, provide an owner dashboard, take online payments or automatically confirm orders. Cart data is temporary in the visitor's browser. For saved orders, payments or a staff dashboard, add a secure backend later. Never put secret/service-role API keys in browser JavaScript.
