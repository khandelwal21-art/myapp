
# Project Blueprint: Office Management App

## 1. Overview

This document outlines the architecture, features, and design principles for the Office Management App. The application is built with Flutter and GetX, focusing on a clean, modular, and scalable structure.

---

## 2. Core Architecture

- **State Management:** GetX for reactive state management, dependency injection, and routing.
- **Project Structure:** A feature-based structure (`lib/app/modules/`) where each feature has its own `views`, `controllers`, and `bindings`.
- **Data:** All data is managed locally within services (`lib/app/data/services/`) and represented by models (`lib/app/data/models/`).

---

## 3. Style & Design

- **Theme:** The app uses the Material Design component library. The default theme is based on `Colors.blue`.
- **Layout:** The UI is designed to be clean, intuitive, and responsive.

---

## 4. Implemented Features

### 4.1. Core Navigation
- A `BottomNavigationBar` provides access to the main modules.

### 4.2. Task Manager
- **Functionality:** Users can add, view, and manage tasks with a real-time countdown timer for deadlines.
- **Data Model:** `Task` model with `id`, `title`, `description`, `startTime`, and `endTime`.
- **Service:** `TaskService` manages a static list of tasks.
- **Notifications:** `NotificationService` schedules local notifications for task deadlines.
- **UI:** A reactive list view (`TasksView`) and a detailed view (`TaskDetailView`) with a live countdown.

---

## 5. Current Plan: Expense Manager Feature

This plan details the implementation of a comprehensive Expense Manager, including data management, UI, and visual reporting on the dashboard.

### Step 1: Data Model & Service
- **`Expense` Model:** Create an `expense_model.dart` file with a class containing `id`, `category` (enum), `amount` (double), `description` (String), and `timestamp` (DateTime).
- **`ExpenseService`:** Create an `expense_service.dart` to manage a static list of expenses. It will include methods to add, edit, delete, and retrieve expenses.

### Step 2: Controller Logic
- **`ExpensesController`:** This controller will manage the state for the `ExpensesView`. It will:
  - Hold an `RxList` of expenses fetched from the `ExpenseService`.
  - Contain methods for adding, editing, and deleting expenses.
  - Implement filtering logic (e.g., by category, date range) and sorting logic (e.g., by amount, date).

### Step 3: UI Implementation
- **`ExpensesView`:** Redesign this view to:
  - Display a list of expenses with key details.
  - Include a `FloatingActionButton` to open an "Add Expense" dialog.
  - Add UI controls (e.g., dropdowns, date pickers) for filtering and sorting.
- **`Add/Edit Expense Dialog`:** Create a dialog for users to input or modify expense details.

### Step 4: Dashboard Integration
- **Charting Library:** Add the `fl_chart` package to the project for creating visual reports.
- **`DashboardController`:** Update this controller to aggregate expense data from the `ExpenseService`.
- **`DashboardView`:** Add visual components to the dashboard, such as:
  - A pie chart showing the distribution of expenses by category.
  - Tiles displaying key metrics like "Total Expenses Today" or "Monthly Spending."
