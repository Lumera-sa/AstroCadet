# AstroCadet 🚀

A landscape 2D educational simulation game built with **Flutter**, placing the player in the role of a cadet commanding a Martian outpost (**Outpost Theta-9**) for **NASA Space Apps Challenge 2026**, designed to teach **kids** the trade-offs behind real space missions.

📁 **Full Project Details, Pitch Deck & Resources:**  
[View AstroCadet Folder on Google Drive](https://drive.google.com/drive/folders/1BcE1ZuZHOXIPtT4sXWdh8tQ188_VaCEW?usp=sharing)

---

## Target Audience & Educational Purpose
* **Target Audience:** **Kids** — tailored to introduce young learners to resource planning and real trade-offs without overwhelming technical jargon.
* **Why This Game?** Posters and abstract facts teach trivia without decisions, mission tools are too complex for kids, and pure entertainment can lose scientific accuracy. **AstroCadet** gives kids meaningful choices where every decision has a cost and a clear consequence for crew survival.

---

## How to Play
* **Mission Length:** Survive for **20 Sols** (a Martian day is roughly 24 hours and 39 minutes, per NASA GISS).
* **Crew & Action Points:** Command a **4-person crew** and spend **3 Action Points (AP)** per Sol to build, repair, maintain, mine, or respond to events.
* **Six-Step Sol Loop & Six Resources:** Balance **6 resources** through a fixed sequence every Sol:
  1. **Morning Report**
  2. **Event Roll**
  3. **Decide**
  4. **Simulation**
  5. **Feedback**
  6. **Fail Check** — the mission ends if oxygen runs out, crew health hits zero, or radiation reaches 100.
* **The Hidden Challenge:** Having only one of each life-support building (oxygen, water, food) is not enough over time. Expanding and balancing life-support capacity ahead of communication blackouts (such as Mars solar conjunction around Sol 10) is key to surviving to Sol 20.

---

## Buildings & Game Values
* **Solar Panels:** Generate energy, but output drops during dust storms and if neglected.
* **Nuclear Unit:** High material cost, unaffected by dust storms.
* **Battery:** Stores energy without generating it on its own.
* **Oxygen Generator:** Produces oxygen while consuming energy, and can experience malfunctions.
* **Water Recycler:** Recycles water while consuming energy, and wears down without upkeep.
* **Greenhouse:** Produces food after startup and uses energy, with risk of contamination.

---

## NASA Sources & Science vs. Game Values
**AstroCadet** grounds its concepts and events in **NASA** sources while clearly separating **real science** from **game values**:

* **Real-World Anchors from NASA:**
  * **Dust Storms:** Mars dust storms blocking sunlight (e.g., the 2018 global dust storm — *NASA Science*).
  * **Solar Flares:** Elevated radiation readings observed during solar activity (*NASA/JPL — Curiosity*).
  * **Solar Conjunction:** Direct communication pauses around Mars for roughly two weeks roughly every two years (*NASA/JPL*).
  * **Habitat & Life-Support Realities:** Hatch/ultrasound leak isolation, oxygen generator shutdowns, water recovery challenges, and plant growth experiments on the ISS (*NASA ISS Blog* & *NASA NTRS*).
  * **Martian Day (`Sol`):** Martian timekeeping reference (*NASA GISS*).
* **Game Values:** Percentages, event probabilities and durations, building costs and outputs, and simplified habitat radiation shielding are **game design numbers** created for gameplay and learning balance rather than raw NASA telemetry.

---

## Under the Hood
* **Framework & Simulation Engine:** Built with **Flutter** and a **Pure Dart** simulation engine separated from the UI for deterministic testing and reliability.
* **UI & Assets:** Features Egyptian Arabic interface text, custom **Figma** assets, and sound design.

---

## Team
Developed by **Team AstroCadet** under **Lumera-sa** (Assiut, Egypt) for **NASA Space Apps Challenge 2026**.
