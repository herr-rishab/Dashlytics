# Dashlytics | AI Powered Narrative Dashboard 📊🤖

![Platform](https://img.shields.io/badge/Platform-Android%20and%20iOS-informational)
![Tech](https://img.shields.io/badge/Built%20With-FlutterFlow-blue)
![AI](https://img.shields.io/badge/AI-Google%20Gemini-red)
![Backend](https://img.shields.io/badge/Backend-Firebase-green)

Dashlytics is an AI powered narrative dashboard designed to simplify business analytics. It transforms raw sales data into easy to understand summaries, story cards, predictions, and voice assisted insights.  
This project was built for **Build Fest '25**, hosted by **Google and FlutterFlow**, and was selected as a **finalist** from global submissions.

---

### 🔗 Demo Video

<a href="https://www.youtube.com/watch?v=y_FnW5DuiXM" target="_blank">
  <img src="https://img.shields.io/badge/Watch%20Demo-YouTube-red?style=for-the-badge" height="55"/>
</a>

---

### ✨ Key Features

#### AI Narrative Dashboard
* Clean overview of key metrics like total sales, number of orders, and performance trend
* Automatic weekly summaries written in plain language
* Top products and category highlights updated in real time

#### AI Story Cards
* Generates story style insights from weekly data
* Includes voice narration for hands free use
* Helps businesses quickly understand trends, strengths, and issues
* Each card explains what happened and what action to take

#### Lumen AI Assistant
* Chat with Lumen to ask anything about your business data
* Responds with concise insights and reads responses aloud
* Ideal for exploring deeper questions beyond preset metrics

#### Predictions and Alerts
* Next week sales prediction based on recent trends
* Detection of slow moving or underperforming products
* AI generated recommendations to fix issues

---

### 📸 Screenshots

<table>
  <tr>
    <td align="center"><strong>Splash</strong></td>
    <td align="center"><strong>Home</strong></td>
    <td align="center"><strong>Story Cards</strong></td>
  </tr>
  <tr>
    <td><img src="https://pub-d9afa562558146b39c2630ebdaf3018a.r2.dev/Dashlytics%20/Splash" width="260"/></td>
    <td><img src="https://pub-d9afa562558146b39c2630ebdaf3018a.r2.dev/Dashlytics%20/Home" width="260"/></td>
    <td><img src="https://pub-d9afa562558146b39c2630ebdaf3018a.r2.dev/Dashlytics%20/StoryCards" width="260"/></td>
  </tr>
  <tr>
    <td align="center"><strong>Lumen</strong></td>
    <td align="center"><strong>Lumen Response</strong></td>
    <td></td>
  </tr>
  <tr>
    <td><img src="https://pub-d9afa562558146b39c2630ebdaf3018a.r2.dev/Dashlytics%20/Lumen" width="260"/></td>
    <td><img src="https://pub-d9afa562558146b39c2630ebdaf3018a.r2.dev/Dashlytics%20/Lumen%20Response" width="260"/></td>
    <td></td>
  </tr>
</table>

---

### 🛠️ Tech Stack

* **Framework:** FlutterFlow
* **AI:** Google Gemini (Generative text, insights, recommendations)
* **Voice:** Text to speech narration for story cards and Lumen responses
* **Backend:** Firebase (Auth, Firestore, Cloud Functions)

---

### 🚀 Highlights

* Finalist at **Build Fest '25** hosted by **Google x FlutterFlow**
* Turns complex business data into clear, human readable insights
* Combines analytics, AI, and storytelling for better decision making
* Fully voice enabled for hands free operation
* Ideal for founders, managers, and small businesses

---

### 🔐 API Keys & Configuration

All API keys have been removed from the repository. To run the app locally:

1. Pass runtime secrets via Dart defines, for example:
   ```
   flutter run \
     --dart-define=GEMINI_API_KEY=YOUR_KEY \
     --dart-define=GOOGLE_TEXT_TO_SPEECH_API_KEY=YOUR_KEY \
     --dart-define=FIREBASE_WEB_API_KEY=YOUR_KEY
   ```
2. Provide your own `google-services.json` and `GoogleService-Info.plist` files that contain platform specific Firebase keys. The committed versions are templates and must be replaced before building.
