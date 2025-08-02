# 💸 My Little Expense Tracker 

Hey there! 👋 This is my Flutter expense tracker app. Built this as part of my portfolio to showcase clean architecture and responsive design skills.

## 🎨 App Design

Here's what it actually looks like:

![App Design](assets/design.jpg)

## 😅 What Actually Works

- ✅ **Dashboard**: Shows some fake numbers (looks professional though!)
- ✅ **Add Transaction**: You can pretend to add expenses and income
- ✅ **Transaction List**: Lists your imaginary transactions
- ✅ **Profile**: Change your name, toggle some switches that do nothing
- ✅ **Analytics**: Exists but shows placeholder charts 📊
- ✅ **Responsive**: Actually works on different screen sizes! 🎉

## 🤷‍♂️ What Doesn't Work Yet

- ❌ No real database (everything disappears when you close the app)
- ❌ No user authentication (we're all John Doe here)
- ❌ No real calculations (math is hard)
- ❌ Dark mode button exists but... surprise! It doesn't work 🌙

## 🛠️ Built With

- **Flutter** - 3+ years of experience with this beauty
- **GetX** - For clean state management and architecture
- **Responsive Design** - Custom utilities for multi-device support

## 🚀 How to Run This Thing

```bash
# First, clone this masterpiece
git clone https://github.com/Nassim-FH/expense_tracker_app.git

# Go into the folder
cd expense_tracker_app

# Get the stuff
flutter pub get

# Cross your fingers and run
flutter run
```

## 📱 The Architecture Thing

Each screen has 3 files because GetX told me to:
- `screen.dart` - The pretty stuff you see
- `controller.dart` - The brain (currently smooth brain)
- `binding.dart` - The glue that holds it together

```
lib/modules/
├── dashboard/      # Home sweet home
├── add_transaction/    # Add fake money
├── transaction_list/   # See fake money
├── analytics/      # Pretty fake charts
└── profile/        # Be someone else
```

## 🎯 Future Plans (Maybe)

- [ ] Actually save data somewhere (Firebase or SQLite)
- [ ] Make the numbers mean something
- [ ] Add real authentication
- [ ] Fix that dark mode button
- [ ] Connect to a real backend API

## 🤝 Want to Help?

Feel free to contribute and make this app production-ready! Open to PRs and suggestions. 😉

## 📄 License

MIT License - Do whatever you want with this beautiful mess.

## 👨‍💻 Made By

**Nassim** - Flutter Developer with 3+ years experience, building this for my portfolio to showcase clean architecture patterns and responsive design skills.

---

*P.S.: The responsive design actually works perfectly! Try resizing your window - desktop, tablet, mobile layouts all adapt beautifully. 🎊*
