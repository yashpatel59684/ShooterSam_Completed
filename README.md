# ShooterSam (`ShooterSam_Completed`)

- **Unreal Engine Version:** `5.6`
- **Project File:** `ShooterSam.uproject`
- **Default Map:** `/Game/MyStuff/Maps/MainLevel`
- **Enabled Plugins:** `ModelingToolsEditorMode`, `StateTree`, `GameplayStateTree`, `CascadeToNiagaraConverter`

## Overview
A third-person sci-fi shooter built in Unreal Engine 5.6 with C++ and Blueprints. The player controls a character equipped with a hitscan/trace-based weapon (`AGun`), fighting AI-controlled enemies driven by Behavior Trees and Blackboard services. This `_Completed` version also includes full environment/character asset packs (`ParagonWraith`, `StarterBundle` sci-fi hallways/interiors/props) alongside the UE 5.6 template variants (`Variant_Combat`, `Variant_Platforming`, `Variant_SideScrolling`).

## C++ Architecture (`Source/ShooterSam/`)
- **Player & Character:**
  - `AShooterSamCharacter` — Character movement, Enhanced Input (`Move`, `Look`, `Shoot`), health/damage handling (`OnDamageTaken`), and HUD updates (`UpdateHUD`).
  - `AShooterSamPlayerController` — Input Mapping Context setup and HUD widget ownership.
  - `AShooterSamGameMode` — Core game mode rules.
- **Weapons & UI:**
  - `AGun` — Weapon actor with `PullTrigger()` firing logic.
  - `UHUDWidget` — `UUserWidget` subclass exposing `SetHealthBarPercent(float NewPercent)`.
- **Enemy AI (Behavior Tree & Blackboard):**
  - `AShooterAI` (`AAIController`) — Initializes and runs the AI Behavior Tree (`StartBehaviorTree`).
  - `UBTService_PlayerLocation` & `UBTService_PlayerLocationIfSeen` — Blackboard services tracking player location and line-of-sight.
  - `UBTTaskNode_Shoot` & `UBTTask_ClearBlackboardValue` — Behavior Tree tasks for firing and clearing blackboard keys.
- **Included Template Variants:** `Variant_Combat`, `Variant_Platforming`, `Variant_SideScrolling`.

## Key Maps
- `Content/MyStuff/Maps/MainLevel.umap` (Default)
- `Content/MyStuff/Maps/TestLevel.umap`
- `Content/ThirdPerson/Lvl_ThirdPerson.umap` & `Content/Variant_*/Lvl_*.umap`
- `Content/ParagonWraith/` & `Content/StarterBundle/` showcase maps

## Build & Run
Open `ShooterSam.uproject` in Unreal Engine 5.6, or build via CLI:
```powershell
& "E:\Yash\Unreal\Engine\UE_5.6\Engine\Build\BatchFiles\Build.bat" ShooterSamEditor Win64 Development -Project="E:\Yash\Unreal\Projects\ShooterSam_Completed\ShooterSam.uproject" -WaitMutex -NoHotReload
```
