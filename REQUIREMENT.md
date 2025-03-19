## Requirements  
You are building both the front end and back end for a high-traffic e-commerce platform that processes thousands of orders daily. Each order goes through several stages, from creation to delivery processing. Consider you have 4 order statuses:

- **Order Placed**
- **Confirmed**
- **In-progress**
- **Delivery**

When a user places an order, the system will validate their authentication using JWT or any authentication gem.

You have to design a basic admin dashboard to update the order status by authenticating the admin, which will be created using seed data (username and email). By clicking on the button of confirmation/in-progress/delivery based on the product stock, the order status will be updated. Users will receive notifications for every status change.

### Hints  
- **User**: name, email, password (Devise or custom auth)
- **Product**: name, description, price, stock
- **Order**: user_id, total_price, status
- **OrderItem**: order_id, product_id, quantity, price
- **Notification**: order_id, user_id, body

---

## Tasks  
_All actions should respond in both HTML and JSON formats._

1. Run the application inside a Docker container.
2. Create a method in the seed file to populate products into the database.
3. Develop a User Dashboard to display:
   - Products with stock and price
   - Orders with user email
   - (Frontend can use HTML, CSS, Tailwind, Bootstrap, JS, or jQuery. **ReactJS is a bonus**.)
   - (For authentication, you can use JWT, bcrypt, or Devise.)
4. **POST /orders**: Create an order for an authenticated user (Basic details only).
5. **PATCH /orders/{id}/status**: Update an order by an admin with proper authentication.
6. **GET /products**: Return a list of products with available stock and price.
   - (**Bonus** if you use GraphQL.)
7. **GET /users**: Return a list of users who have spent more than $500 in the last 3 months (use joins and group).
8. Use **Active Job/Any Background Job** to send an email confirmation after an order is placed.
9. Implement a **notification service** to send notifications to users for every status change of their order.
10. Write **RSpec tests** for:
    - Models (validations and associations).

---

## Evaluation Criteria and Submission Guidelines  
- **Code quality and organization**
- **Proper usage of Rails best practices** (e.g., service objects, presenters)
- **Ensure data security**
- **Use low-level caching** to store and retrieve the total number of products sold
- **Add pagination** where needed
- **Test coverage and test structure**
- **Efficient database queries** (avoiding N+1 problems)
- **Clear, meaningful commit history** (if done as a Git project)
- **UI Beautification is NOT part of the evaluation criteria**
