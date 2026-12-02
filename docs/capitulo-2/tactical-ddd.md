<div align="justify">

# 2.6. Tactical-Level Domain-Driven Design

El diseño táctico describe Backend v1.0.1 y Android Kotlin v1.0.3. Las tablas seleccionan elementos de esas etiquetas. En el servidor, las interfaces REST llaman a servicios y consultas, que aplican reglas del dominio y delegan la persistencia. Kotlin agrupa pantallas, estado y acceso remoto por función. Atención y vinculación comparten el paquete `features/linking` en el cliente; la lectura clínica del ganadero también usa `features/livestock`. Identidad cuenta con componentes compartidos de red y sesión. Los diagramas de componentes C4 del §2.5.3.4 muestran esas dependencias.

El diseño de datos se verificó contra el catálogo de un PostgreSQL aislado reconstruido con V1–V20. Las tablas resumen columnas y tipos representativos; las FK enumeradas son restricciones físicas, y no designan por sí solas todas las relaciones de negocio que se usan mediante identificadores.


## 2.6.1. Livestock Management Bounded Context

El contexto administra fincas, especies, inventario y observaciones. La API limita lecturas al propietario o al veterinario autorizado. El cupo y el código por propietario se controlan en el servidor.

### Domain Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [Animal](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/domain/Animal.java) | `id: UUID`, `version: Long`, `farmId: UUID`, `ownerId: UUID`, `speciesId: UUID` · `AnimalRegistered()`, `AnimalDeactivated()`, `ObservationRegistered()`, `register()`, `restore()` |
| Backend | [AnimalCode](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/domain/AnimalCode.java) | `value: String` · `of()` |
| Backend | [Farm](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/domain/Farm.java) | `id: UUID`, `ownerId: UUID`, `name: String`, `location: String`, `createdAt: Instant` · `create()`, `restore()`, `belongsTo()` |
| Backend | [Species](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/domain/Species.java) | `id: UUID`, `name: String`, `description: String`, `photoUrl: String`, `createdAt: Instant` · `restore()` |
| Backend | [InventoryCapacity](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/domain/InventoryCapacity.java) | `ownerId: UUID`, `allowedAnimals: int`, `activeAnimals: int`, `lastPlanRevision: long`, `version: long` · `InventoryLimitUpdated()`, `create()`, `restore()`, `hasAvailableSlot()`, `occupySlot()` |
| Backend | [AnimalObservation](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/domain/AnimalObservation.java) | `id: UUID`, `authorId: UUID`, `text: String`, `createdAt: Instant` · `create()`, `restore()` |
| Backend | [AnimalRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/domain/AnimalRepository.java) | Contrato o modelo: `AnimalRepository` |
| Kotlin | [LivestockRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/domain/LivestockRepository.kt) | `observations()`, `addObservation()`, `updateAnimal()`, `deactivateAnimal()`, `createAnimal()` |
| Kotlin | [AnimalRegistration](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/domain/AnimalRegistration.kt) | `animalInputErrors()`, `uuid()` |
| Kotlin | [AnimalEditing](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/domain/AnimalEditing.kt) | `animalEditErrors()` |
| Kotlin | [AnimalObservations](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/domain/AnimalObservations.kt) | `validObservationText()` |

### Interface Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [AnimalController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/interfaceapi/AnimalController.java) | `AnimalDataRequest()`, `AnimalUpdateRequest()`, `StatusRequest()`, `ObservationRequest()`, `InventoryResponse()` |
| Backend | [FarmController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/interfaceapi/FarmController.java) | `CreateFarmRequest()`, `FarmResponse()`, `FarmAnimalsResponse()`, `create()`, `list()` |
| Backend | [SpeciesController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/interfaceapi/SpeciesController.java) | `list()` |
| Kotlin | [LivestockViewModel](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/presentation/LivestockViewModel.kt) | `start()`, `refreshFoundation()`, `refreshAfterMutation()`, `filter()`, `selectFarm()` |
| Kotlin | [AnimalObservationViewModel](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/presentation/AnimalObservationViewModel.kt) | `load()`, `begin()`, `acknowledge()`, `save()`, `close()` |
| Kotlin | [AnimalScreens](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/presentation/AnimalScreens.kt) | Componente Kotlin del flujo. |
| Kotlin | [LivestockScreen](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/presentation/LivestockScreen.kt) | Contrato o modelo: `class` |
| Kotlin | [AnimalEditingScreens](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/presentation/AnimalEditingScreens.kt) | Componente Kotlin del flujo. |

### Application Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [LivestockService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/application/LivestockService.java) | `createFarm()`, `registerAnimal()`, `updateAnimal()`, `deactivateAnimal()`, `changeAnimalStatus()` |
| Backend | [LivestockQueries](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/application/LivestockQueries.java) | `AnimalListItem()`, `SpeciesView()`, `search()`, `countActive()`, `countActiveInFarm()` |
| Kotlin | [LivestockUseCases](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/application/LivestockUseCases.kt) | Contrato o modelo: `QueryInventory`, `CreateFarm` |

### Infrastructure Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [AnimalRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/infrastructure/AnimalRepositoryImpl.java) | `save()`, `findById()`, `search()`, `countActiveByOwners()`, `countActiveInFarm()` |
| Backend | [FarmRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/infrastructure/FarmRepositoryImpl.java) | `save()`, `findById()`, `findByOwnerId()` |
| Backend | [InventoryCapacityRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/livestock/infrastructure/InventoryCapacityRepositoryImpl.java) | `save()`, `findByOwnerId()` |
| Kotlin | [LivestockApi](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/infrastructure/LivestockApi.kt) | Contrato o modelo: `FarmDto`, `SpeciesDto`, `AnimalDto`, `InventoryDto`, `CapacityDto` |
| Kotlin | [LivestockRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/infrastructure/LivestockRepositoryImpl.kt) | `invalid()`, `id()`, `text()`, `count()`, `owned()` |

### Bounded Context Software Architecture Component Level Diagram

![Vista de componentes Livestock](../../assets/images/software-architecture/AnitecLivestockDetail.png)

### Bounded Context Domain Layer Class Diagram

![Modelo de clases del dominio de Livestock Management](../../assets/images/software-architecture/tb2-livestock-domain.svg)

### Bounded Context Database Design

| Tabla | Columnas y tipos seleccionados | Claves y restricciones |
| --- | --- | --- |
| `livestock_animal_codes` | `owner_id uuid`, `code character varying(30)`, `animal_id uuid`, `reserved_at timestamp with time zone` | `PK (owner_id, code)`; `FK (owner_id, animal_id) → livestock_animals(owner_id, id)`; CHECK: `livestock_animal_codes_code_check` |
| `livestock_animals` | `id uuid`, `farm_id uuid`, `owner_id uuid`, `species_id uuid`, `code character varying(30)` | `PK (id)`; `UNIQUE (owner_id, code)`; `UNIQUE (owner_id, id)`; `FK (farm_id) → livestock_farms(id)`; `FK (species_id) → livestock_species(id)`; CHECK: `ck_animal_code_format`, `livestock_animals_birth_date_check`, `livestock_animals_sex_check` |
| `livestock_code_changes` | `id uuid`, `animal_id uuid`, `old_code character varying(30)`, `new_code character varying(30)`, `author_id uuid` | `PK (id)`; `FK (animal_id) → livestock_animals(id)`; CHECK: `livestock_code_changes_check` |
| `livestock_code_counters` | `owner_id uuid`, `next_value bigint` | `PK (owner_id)`; CHECK: `livestock_code_counters_next_value_check` |
| `livestock_farms` | `id uuid`, `farmer_id uuid`, `name character varying(150)`, `location character varying(255)`, `created_at timestamp with time zone` | `PK (id)` |
| `livestock_inventory_capacity` | `owner_id uuid`, `allowed_animals integer`, `active_animals integer`, `last_plan_revision bigint`, `updated_at timestamp with time zone` | `PK (owner_id)` |
| `livestock_observations` | `id uuid`, `animal_id uuid`, `author_id uuid`, `text text`, `created_at timestamp with time zone` | `PK (id)`; `FK (animal_id) → livestock_animals(id)`; CHECK: `livestock_observations_text_check` |
| `livestock_species` | `id uuid`, `name character varying(100)`, `description text`, `photo_url text`, `created_at timestamp with time zone` | `UNIQUE (name)`; `PK (id)` |

<figure class="database-sheet">
  <img src="../../assets/images/database/v20/v20-livestock.svg" alt="Diagrama PostgreSQL V20 de Livestock Management" />
  <figcaption><strong>Livestock Management · PostgreSQL V20.</strong> 8 tablas y 5 FK. La reserva de códigos conserva la FK compuesta y diferida hacia el animal.</figcaption>
</figure>

## 2.6.2. Veterinary Care Bounded Context

La agenda y la atención se gobiernan por vínculo, rol y asignación. Un control puede originarse en una atención. La agenda asocia una atención propia de la cita y el registro clínico conserva versiones de edición.

### Domain Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [VeterinaryAppointment](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/care/domain/VeterinaryAppointment.java) | `id: UUID`, `animalId: UUID`, `ownerId: UUID`, `veterinarianId: UUID`, `type: Type` · `VisitScheduled()`, `scheduleVisit()`, `scheduleFollowUp()`, `restore()`, `changeStatus()` |
| Backend | [CareRecord](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/care/domain/CareRecord.java) | `id: UUID`, `animalId: UUID`, `ownerId: UUID`, `veterinarianId: UUID`, `appointmentId: UUID` · `AttentionRegistered()`, `InstructionsRegistered()`, `InstructionsUpdated()`, `register()`, `restore()` |
| Backend | [AppointmentRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/care/domain/AppointmentRepository.java) | Contrato o modelo: `AppointmentRepository` |
| Backend | [CareRecordRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/care/domain/CareRecordRepository.java) | Contrato o modelo: `CareRecordRepository` |
| Kotlin | [FarmerVisit](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/domain/FarmerVisit.kt) | Contrato o modelo: `FarmerVisit` |
| Kotlin | [VisitInput](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/domain/VisitInput.kt) | `visitLocalMillis()`, `visitInputValid()` |
| Kotlin | [BasicCare](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/domain/BasicCare.kt) | `acceptsEdit()`, `civilDateAt()`, `clinicalDateLimit()`, `careDateIssue()`, `careTitleIssue()` |

### Interface Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [AppointmentController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/care/interfaceapi/AppointmentController.java) | `ScheduleVisitRequest()`, `FollowUpRequest()`, `StatusRequest()`, `RescheduleVisitRequest()`, `VisitResponse()` |
| Backend | [CareRecordController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/care/interfaceapi/CareRecordController.java) | `AttentionRequest()`, `TreatmentRequest()`, `VaccinationRequest()`, `AttentionEditRequest()`, `InstructionsRequest()` |
| Kotlin | [VisitsViewModel](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/presentation/VisitsViewModel.kt) | `close()`, `allowed()`, `focusDay()`, `load()`, `select()` |
| Kotlin | [BasicCareViewModel](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/presentation/BasicCareViewModel.kt) | `maxDate()`, `today()`, `canEditAttention()`, `readCareItems()`, `addCareItem()` |
| Kotlin | [FarmerVisitsViewModel](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/presentation/FarmerVisitsViewModel.kt) | `close()`, `load()` |
| Kotlin | [BasicCareScreens](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/presentation/BasicCareScreens.kt) | `BasicCareForm()`, `careFormErrors()`, `ClinicalDateField()`, `CareFieldError()`, `ExistingClinicalComponents()` |
| Kotlin | [ClinicalComponentScreens](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/presentation/ClinicalComponentScreens.kt) | `ClinicalDraftFields()`, `ClinicalAction()`, `DraftRow()`, `ClinicalEditor()`, `ClinicalAnimalCard()` |
| Kotlin | [VisitScreens](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/presentation/VisitScreens.kt) | `civil()`, `shiftDay()`, `VisitRows()`, `VisitRescheduleModal()`, `VisitDatePicker()` |
| Kotlin | [FarmerVisitScreens](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/presentation/FarmerVisitScreens.kt) | Componente Kotlin del flujo. |
| Kotlin | [RecentCareScreen](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/presentation/RecentCareScreen.kt) | `preview()`, `resumed()`, `all()`, `more()`, `refresh()` |

### Application Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [CareService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/care/application/CareService.java) | `TreatmentInput()`, `VaccinationInput()`, `CareItemInput()`, `scheduleVisit()`, `scheduleFollowUp()` |
| Backend | [CareQueries](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/care/application/CareQueries.java) | `AttentionSummary()`, `TreatmentView()`, `VaccinationView()`, `InstructionView()`, `AttentionDetail()` |

### Infrastructure Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [AppointmentRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/care/infrastructure/AppointmentRepositoryImpl.java) | `save()`, `findById()`, `findByIdForUpdate()`, `findByVeterinarianAndRange()`, `findUpcomingByOwner()` |
| Backend | [CareRecordRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/care/infrastructure/CareRecordRepositoryImpl.java) | `save()`, `findById()`, `findByIdForUpdate()`, `saveEditSnapshot()`, `insertCareItem()` |
| Kotlin | [LinkingApi](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/infrastructure/LinkingApi.kt) | `recentCare()`, `medicalHistory()`, `editCare()`, `careItems()`, `addCareItem()` |
| Kotlin | [LivestockApi](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/infrastructure/LivestockApi.kt) | Contrato o modelo: `FarmDto`, `SpeciesDto`, `AnimalDto`, `InventoryDto`, `CapacityDto` |
| Kotlin | [RecentCare](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/livestock/infrastructure/RecentCare.kt) | `recentCare()`, `text()` |

### Bounded Context Software Architecture Component Level Diagram

![Vista de componentes Care](../../assets/images/software-architecture/AnitecCareDetail.png)

### Bounded Context Domain Layer Class Diagram

![Modelo de clases del dominio de Veterinary Care](../../assets/images/software-architecture/tb2-care-domain.svg)

### Bounded Context Database Design

| Tabla | Columnas y tipos seleccionados | Claves y restricciones |
| --- | --- | --- |
| `care_appointments` | `id uuid`, `animal_id uuid`, `owner_id uuid`, `veterinarian_id uuid`, `type character varying(10)` | `PK (id)`; CHECK: `care_appointments_schedule_after_creation`, `care_appointments_status_check`, `care_appointments_type_check` |
| `care_instruction_versions` | `id uuid`, `care_record_id uuid`, `content text`, `author_id uuid`, `created_at timestamp with time zone` | `PK (id)`; `FK (care_record_id) → care_records(id)`; CHECK: `care_instruction_versions_content_check` |
| `care_items` | `id uuid`, `care_record_id uuid`, `content text`, `author_id uuid`, `created_at timestamp with time zone` | `PK (id)`; `FK (care_record_id) → care_records(id)`; CHECK: `care_items_content_check` |
| `care_record_edit_history` | `care_record_id uuid`, `version bigint`, `title character varying(150)`, `description text`, `attention_date date` | `PK (care_record_id, version)`; `FK (care_record_id) → care_records(id)`; CHECK: `care_record_edit_history_version_check` |
| `care_records` | `id uuid`, `animal_id uuid`, `owner_id uuid`, `veterinarian_id uuid`, `appointment_id uuid` | `PK (id)`; `UNIQUE (appointment_id)`; `FK (appointment_id) → care_appointments(id)`; CHECK: `care_records_attention_date_check`, `care_records_version_check` |
| `care_treatments` | `id uuid`, `care_record_id uuid`, `description text`, `applied_date date`, `created_at timestamp with time zone` | `PK (id)`; `FK (care_record_id) → care_records(id)`; CHECK: `care_treatments_applied_date_check`, `care_treatments_description_check`, `care_treatments_name_check` |
| `care_vaccinations` | `id uuid`, `care_record_id uuid`, `name character varying(150)`, `applied_date date`, `created_at timestamp with time zone` | `PK (id)`; `FK (care_record_id) → care_records(id)`; CHECK: `care_vaccinations_applied_date_check`, `care_vaccinations_observations_check` |

<figure class="database-sheet">
  <img src="../../assets/images/database/v20/v20-care.svg" alt="Diagrama PostgreSQL V20 de Veterinary Care" />
  <figcaption><strong>Veterinary Care · PostgreSQL V20.</strong> 7 tablas y 6 FK. Cada atención puede referir una cita. Cada cita admite como máximo una atención por esa FK.</figcaption>
</figure>

## 2.6.3. Veterinary Linking Bounded Context

La invitación tiene destinatario, vencimiento y estado. La aceptación puede ocupar capacidad y crear el vínculo. La revocación del propietario retira el permiso de consulta aunque la sesión del veterinario siga vigente.

### Domain Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [LinkingInvitation](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/domain/LinkingInvitation.java) | `id: UUID`, `farmerId: UUID`, `vetEmail: String`, `vetId: UUID`, `status: Status` · `InvitationSent()`, `InvitationAnswered()`, `create()`, `restore()`, `requirePending()` |
| Backend | [VeterinaryLink](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/domain/VeterinaryLink.java) | `id: UUID`, `invitationId: UUID`, `farmerId: UUID`, `vetId: UUID`, `status: Status` · `LinkRevoked()`, `activate()`, `restore()`, `revoke()`, `isActive()` |
| Backend | [LinkingCapacity](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/domain/LinkingCapacity.java) | `vetId: UUID`, `allowedRanchers: int`, `activeLinks: int`, `lastPlanRevision: long`, `version: long` · `LinkingLimitUpdated()`, `create()`, `restore()`, `hasAvailableSlot()`, `occupySlot()` |
| Backend | [InvitationRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/domain/InvitationRepository.java) | Contrato o modelo: `InvitationRepository` |
| Backend | [VeterinaryLinkRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/domain/VeterinaryLinkRepository.java) | Contrato o modelo: `VeterinaryLinkRepository` |
| Kotlin | [LinkingRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/domain/LinkingRepository.kt) | `recentCare()`, `editCare()`, `careItems()`, `addCareItem()`, `medicalHistory()` |

### Interface Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [InvitationController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/interfaceapi/InvitationController.java) | `SendInvitationRequest()`, `RespondRequest()`, `InvitationResponse()`, `send()`, `pending()` |
| Backend | [VetLinkController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/interfaceapi/VetLinkController.java) | `FarmCount()`, `FarmerEntry()`, `MyFarmersResponse()`, `LinksResponse()`, `CapacityResponse()` |
| Kotlin | [LinkingViewModel](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/presentation/LinkingViewModel.kt) | `close()`, `readToday()`, `refresh()`, `refreshAfterMutation()`, `context()` |
| Kotlin | [LinkingScreens](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/presentation/LinkingScreens.kt) | Componente Kotlin del flujo. |
| Kotlin | [RemoveVetDialog](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/presentation/RemoveVetDialog.kt) | Componente Kotlin del flujo. |

### Application Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [LinkingService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/application/LinkingService.java) | `sendInvitation()`, `respond()`, `revokeLink()`, `onPremiumActivated()`, `onSubscriptionLimitChanged()` |
| Backend | [LinkingQueryService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/application/LinkingQueryService.java) | `PendingInvitationView()`, `LinkView()`, `pendingInvitations()`, `activeLinksAsFarmer()`, `activeLinksAsVeterinarian()` |

### Infrastructure Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [InvitationRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/infrastructure/InvitationRepositoryImpl.java) | `save()`, `findById()`, `findPendingByVeterinarianId()`, `findPendingByPair()` |
| Backend | [VeterinaryLinkRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/infrastructure/VeterinaryLinkRepositoryImpl.java) | `save()`, `findById()`, `findActiveByPair()`, `existsActive()`, `findActiveByFarmerId()` |
| Backend | [LinkingCapacityRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/linking/infrastructure/LinkingCapacityRepositoryImpl.java) | `save()`, `findByVeterinarianId()` |
| Kotlin | [LinkingApi](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/infrastructure/LinkingApi.kt) | `recentCare()`, `medicalHistory()`, `editCare()`, `careItems()`, `addCareItem()` |
| Kotlin | [LinkingRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/linking/infrastructure/LinkingRepositoryImpl.kt) | `invalid()`, `id()`, `text()`, `count()`, `date()` |

### Bounded Context Software Architecture Component Level Diagram

![Vista de componentes Linking](../../assets/images/software-architecture/AnitecLinkingDetail.png)

### Bounded Context Domain Layer Class Diagram

![Modelo de clases del dominio de Veterinary Linking](../../assets/images/software-architecture/tb2-linking-domain.svg)

### Bounded Context Database Design

| Tabla | Columnas y tipos seleccionados | Claves y restricciones |
| --- | --- | --- |
| `linking_capacity` | `vet_id uuid`, `allowed_ranchers integer`, `active_links integer`, `last_plan_revision bigint`, `updated_at timestamp with time zone` | `PK (vet_id)` |
| `linking_invitations` | `id uuid`, `farmer_id uuid`, `vet_email character varying(150)`, `vet_id uuid`, `status character varying(20)` | `PK (id)`; CHECK: `linking_invitations_email_delivery_check`, `linking_invitations_status_check`; Índice único: `uq_invitation_pending` |
| `linking_links` | `id uuid`, `invitation_id uuid`, `farmer_id uuid`, `vet_id uuid`, `status character varying(20)` | `PK (id)`; `FK (invitation_id) → linking_invitations(id)`; CHECK: `linking_links_status_check`; Índice único: `uq_active_link` |

<figure class="database-medium">
  <img src="../../assets/images/database/v20/v20-linking.svg" alt="Diagrama PostgreSQL V20 de Veterinary Linking" />
  <figcaption><strong>Veterinary Linking · PostgreSQL V20.</strong> 3 tablas y 1 FK. La unicidad de los pares activo y pendiente depende del estado de cada registro.</figcaption>
</figure>

## 2.6.4. Subscriptions Bounded Context

Planes, suscripciones y pagos de prueba se gestionan en el backend. Los cambios de plan actualizan los límites de inventario y vinculación. La simulación no acredita procesamiento real con Stripe ni una interfaz de pagos en Kotlin.

### Domain Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [Plan](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/subscriptions/domain/Plan.java) | `id: UUID`, `name: String`, `profile: Role`, `type: PlanType`, `price: BigDecimal` · `restore()`, `supports()`, `isPremium()` |
| Backend | [Subscription](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/subscriptions/domain/Subscription.java) | `id: UUID`, `accountId: UUID`, `profile: Role`, `planId: UUID`, `planType: Plan.PlanType` · `PremiumActivated()`, `SubscriptionLimitChanged()`, `PremiumExpired()`, `RenewalCancelled()`, `createForAccount()` |
| Backend | [Payment](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/subscriptions/domain/Payment.java) | `id: UUID`, `subscriptionId: UUID`, `accountId: UUID`, `planId: UUID`, `gatewayRef: String` · `pending()`, `restore()`, `applyResult()`, `belongsTo()` |
| Backend | [PaymentGateway](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/subscriptions/domain/PaymentGateway.java) | Contrato o modelo: `PaymentGateway` |
| Backend | [SubscriptionRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/subscriptions/domain/SubscriptionRepository.java) | Contrato o modelo: `SubscriptionRepository` |

### Interface Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [SubscriptionController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/subscriptions/interfaceapi/SubscriptionController.java) | `PremiumRequest()`, `ConfirmRequest()`, `plans()`, `mySubscription()`, `requestPremium()` |

### Application Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [SubscriptionService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/subscriptions/application/SubscriptionService.java) | `PlanView()`, `SubscriptionView()`, `CheckoutResult()`, `PaymentResultView()`, `onAccountRegistered()` |

### Infrastructure Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [SubscriptionRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/subscriptions/infrastructure/SubscriptionRepositoryImpl.java) | `save()`, `findByAccountId()`, `findByAccountIdForUpdate()`, `existsByAccountId()`, `findDueAccountIds()` |
| Backend | [PlanRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/subscriptions/infrastructure/PlanRepositoryImpl.java) | `findById()`, `findByProfile()`, `findFreeByProfile()` |
| Backend | [PaymentRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/subscriptions/infrastructure/PaymentRepositoryImpl.java) | `save()`, `findByGatewayRef()`, `findPendingBySubscriptionId()` |

### Bounded Context Software Architecture Component Level Diagram

![Vista de componentes Subscriptions](../../assets/images/software-architecture/AnitecSubscriptionsDetail.png)

### Bounded Context Domain Layer Class Diagram

![Modelo de clases del dominio de Subscriptions](../../assets/images/software-architecture/tb2-subscriptions-domain.svg)

### Bounded Context Database Design

| Tabla | Columnas y tipos seleccionados | Claves y restricciones |
| --- | --- | --- |
| `subscriptions_payments` | `id uuid`, `subscription_id uuid`, `account_id uuid`, `plan_id uuid`, `gateway_ref character varying(100)` | `UNIQUE (gateway_ref)`; `PK (id)`; `FK (subscription_id) → subscriptions_subscriptions(id)`; CHECK: `subscriptions_payments_status_check` |
| `subscriptions_plans` | `id uuid`, `name character varying(50)`, `profile character varying(20)`, `plan_type character varying(20)`, `price numeric(10,2)` | `PK (id)`; CHECK: `subscriptions_plans_plan_type_check`, `subscriptions_plans_profile_check` |
| `subscriptions_subscriptions` | `id uuid`, `account_id uuid`, `profile character varying(20)`, `plan_id uuid`, `plan_type character varying(20)` | `UNIQUE (account_id)`; `PK (id)`; `FK (plan_id) → subscriptions_plans(id)`; CHECK: `subscriptions_subscriptions_plan_type_check`, `subscriptions_subscriptions_profile_check`, `subscriptions_subscriptions_status_check` |

<figure class="database-medium">
  <img src="../../assets/images/database/v20/v20-subscriptions.svg" alt="Diagrama PostgreSQL V20 de Subscriptions" />
  <figcaption><strong>Subscriptions · PostgreSQL V20.</strong> 3 tablas y 2 FK. El pago conserva el identificador lógico del plan. La suscripción lo vincula mediante FK.</figcaption>
</figure>

## 2.6.5. Identity and Access Bounded Context

El backend verifica la cuenta, emite y rota credenciales de sesión y consulta su vigencia en solicitudes autorizadas. Resend participa en el correo transaccional. Android separa el almacenamiento seguro de sesión del inventario y de los datos clínicos.

### Domain Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [Account](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/domain/Account.java) | `id: UUID`, `email: String`, `passwordHash: String`, `name: String`, `lastName: String` · `AccountRegistered()`, `EmailVerified()`, `requirePasswordCompliance()`, `resetPasswordHash()`, `create()` |
| Backend | [AccountRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/domain/AccountRepository.java) | Contrato o modelo: `AccountRepository` |
| Backend | [SessionRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/domain/SessionRepository.java) | Contrato o modelo: `SessionRepository` |
| Backend | [EmailLanguage](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/domain/EmailLanguage.java) | `tag: String` · `tag()`, `fromAcceptLanguage()` |
| Kotlin | [AuthRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/auth/domain/AuthRepository.kt) | `login()`, `restore()`, `refresh()`, `logoutLocally()` |
| Kotlin | [RegistrationRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/auth/domain/RegistrationRepository.kt) | `email()`, `otp()`, `validate()`, `register()`, `verify()` |
| Kotlin | [SessionStore](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/core/session/SessionStore.kt) | `pending()`, `read()`, `write()`, `invalidate()`, `clear()` |

### Interface Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [AuthController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/interfaceapi/AuthController.java) | `RegisterRequest()`, `VerifyRequest()`, `ResendCodeRequest()`, `LoginRequest()`, `RefreshRequest()` |
| Backend | [AccountController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/interfaceapi/AccountController.java) | `AccountProfile()`, `UpdateProfileRequest()`, `me()`, `update()` |
| Backend | [PasswordRecoveryController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/interfaceapi/PasswordRecoveryController.java) | `Request()`, `Confirm()`, `request()`, `confirm()` |
| Kotlin | [LoginScreen](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/auth/presentation/LoginScreen.kt) | `LoginScreen()` |
| Kotlin | [RegisterScreen](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/auth/presentation/RegisterScreen.kt) | `RegisterScreen()`, `CustomTextFieldLabel()`, `AnimatedRoleSelector()` |
| Kotlin | [VerifyEmailScreen](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/auth/presentation/VerifyEmailScreen.kt) | `VerifyEmailScreen()`, `OtpInputField()` |
| Kotlin | [AuthViewModel](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/auth/presentation/AuthViewModel.kt) | `clearVerificationContext()`, `continueVerification()`, `restore()`, `retryStartup()`, `restoreSession()` |
| Kotlin | [RegistrationViewModel](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/auth/presentation/RegistrationViewModel.kt) | `passwordDraftForEntry()`, `updatePasswordDraft()`, `dismissPasswordPrompt()`, `abandon()`, `continueVerification()` |
| Kotlin | [StartupConnectionScreen](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/auth/presentation/StartupConnectionScreen.kt) | `StartupConnectionScreen()` |

### Application Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [IdentityService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/application/IdentityService.java) | `RegisterCommand()`, `RegisterResult()`, `TokenPair()`, `LoginResult()`, `ProfileUpdate()` |
| Backend | [SessionService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/application/SessionService.java) | Contrato o modelo: `SessionService` |
| Kotlin | [AuthUseCases](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/auth/application/AuthUseCases.kt) | Contrato o modelo: `Login`, `RestoreSession`, `Logout` |
| Kotlin | [RegistrationUseCases](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/auth/application/RegistrationUseCases.kt) | Contrato o modelo: `RegisterAccount`, `VerifyAccount`, `ResendVerification` |

### Infrastructure Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [AccountRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/infrastructure/AccountRepositoryImpl.java) | `save()`, `findById()`, `findByIdForUpdate()`, `findByEmail()`, `findByEmailForUpdate()` |
| Backend | [ResendEmailSender](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/infrastructure/ResendEmailSender.java) | `Result()`, `deliver()` |
| Backend | [JdbcSessionRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/identity/infrastructure/JdbcSessionRepository.java) | Contrato o modelo: `JdbcSessionRepository` |
| Backend | [JwtAuthFilter](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/shared/infrastructure/security/JwtAuthFilter.java) | Contrato o modelo: `JwtAuthFilter` |
| Kotlin | [AuthApi](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/auth/infrastructure/AuthApi.kt) | Contrato o modelo: `Envelope`, `FieldError`, `ApiError`, `LoginRequest`, `RefreshRequest` |
| Kotlin | [AuthRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/features/auth/infrastructure/AuthRepositoryImpl.kt) | `invalidateSafely()`, `invalid()`, `text()`, `uuid()`, `role()` |
| Kotlin | [KeystoreSessionStore](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/core/session/KeystoreSessionStore.kt) | `keys()`, `existing()`, `alias()`, `unpack()`, `create()` |
| Kotlin | [AuthorizedRequests](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-mobile-app-kotlin/blob/v1.0.3/app/src/main/java/pe/novatick/anitec/core/network/AuthorizedRequests.kt) | Contrato o modelo: `AuthorizedRequests` |

### Bounded Context Software Architecture Component Level Diagram

![Vista de componentes Identity](../../assets/images/software-architecture/AnitecIdentityDetail.png)

### Bounded Context Domain Layer Class Diagram

![Modelo de clases del dominio de Identity and Access](../../assets/images/software-architecture/tb2-identity-domain.svg)

### Bounded Context Database Design

| Tabla | Columnas y tipos seleccionados | Claves y restricciones |
| --- | --- | --- |
| `identity_accounts` | `id uuid`, `email character varying(150)`, `password_hash character varying(255)`, `name character varying(100)`, `last_name character varying(100)` | `UNIQUE (email)`; `PK (id)`; CHECK: `ck_verification_recovery_counters`, `identity_accounts_role_check`, `identity_accounts_status_check`; Índice único: `identity_verification_emission_unique` |
| `identity_email_delivery_gate` | `id smallint`, `paused_until timestamp with time zone`, `error_category character varying(40)` | `PK (id)`; CHECK: `identity_email_delivery_gate_id_check` |
| `identity_email_outbox` | `id uuid`, `account_id uuid`, `purpose character varying(30)`, `emission_id uuid`, `state character varying(20)` | `UNIQUE (claim_id)`; `UNIQUE (idempotency_key)`; `UNIQUE (nonce)`; `PK (id)`; `UNIQUE (purpose, emission_id)`; `FK (account_id) → identity_accounts(id)`; CHECK: `identity_email_outbox_attempts_check`, `identity_email_outbox_check`, `identity_email_outbox_check1` |
| `identity_password_recovery` | `account_id uuid`, `purpose character varying(30)`, `window_started_at timestamp with time zone`, `emission_count integer`, `last_issued_at timestamp with time zone` | `UNIQUE (emission_id)`; `PK (account_id)`; `FK (account_id) → identity_accounts(id)`; CHECK: `identity_password_recovery_check`, `identity_password_recovery_check1`, `identity_password_recovery_check2` |
| `identity_refresh_tokens` | `id uuid`, `account_id uuid`, `token_digest character varying(64)`, `expires_at timestamp with time zone`, `revoked_at timestamp with time zone` | `PK (id)`; `UNIQUE (token_digest)`; `FK (account_id) → identity_accounts(id)` |
| `identity_session_tokens` | `token_digest character varying(64)`, `session_id uuid`, `created_at timestamp with time zone`, `expires_at timestamp with time zone`, `consumed_at timestamp with time zone` | `PK (token_digest)`; `UNIQUE (session_id, operation_id)`; `UNIQUE (session_id, token_digest)`; `UNIQUE (successor_digest)`; `FK (session_id) → identity_sessions(id)`; `FK (session_id, successor_digest) → identity_session_tokens(session_id, token_digest)`; CHECK: `identity_session_tokens_check`, `identity_session_tokens_check1`, `identity_session_tokens_check2` |
| `identity_sessions` | `id uuid`, `account_id uuid`, `created_at timestamp with time zone`, `expires_at timestamp with time zone`, `revoked_at timestamp with time zone` | `PK (id)`; `FK (account_id) → identity_accounts(id)`; CHECK: `identity_sessions_check` |

<figure class="database-sheet">
  <img src="../../assets/images/database/v20/v20-identity.svg" alt="Diagrama PostgreSQL V20 de Identity and Access" />
  <figcaption><strong>Identity and Access · PostgreSQL V20.</strong> 7 tablas y 6 FK. Cada cuenta tiene hasta una fila de recuperación. Los tokens de sesión conservan una FK compuesta hacia su sucesor.</figcaption>
</figure>

## 2.6.6. Notification Bounded Context

El módulo backend conserva notificaciones internas y reacciona a eventos. Un contrato de puerto en código no acredita una integración con FCM. La lectura de indicaciones clínicas en Kotlin utiliza la API de atención.

### Domain Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [Notification](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/notification/domain/Notification.java) | `id: UUID`, `userId: UUID`, `type: Type`, `title: String`, `message: String` · `create()`, `restore()`, `markRead()` |
| Backend | [NotificationRepository](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/notification/domain/NotificationRepository.java) | Contrato o modelo: `NotificationRepository` |
| Backend | [PushNotificationPort](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/notification/domain/PushNotificationPort.java) | Contrato o modelo: `PushNotificationPort` |

### Interface Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [NotificationController](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/notification/interfaceapi/NotificationController.java) | `list()`, `markRead()` |

### Application Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [NotificationService](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/notification/application/NotificationService.java) | `NotificationView()`, `markRead()`, `listFor()`, `countFor()`, `onInstructionsRegistered()` |

### Infrastructure Layer

| Producto | Elemento del release | Atributos, operaciones o responsabilidad |
| --- | --- | --- |
| Backend | [NotificationRepositoryImpl](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/src/main/java/com/anitec/backend/notification/infrastructure/NotificationRepositoryImpl.java) | `save()`, `findById()`, `findByUserIdOrderByReadAscCreatedAtDesc()`, `countByUserId()` |

### Bounded Context Software Architecture Component Level Diagram

![Vista de componentes Notification](../../assets/images/software-architecture/AnitecNotificationDetail.png)

### Bounded Context Domain Layer Class Diagram

![Modelo de clases del dominio de Notification](../../assets/images/software-architecture/tb2-notification-domain.svg)

### Bounded Context Database Design

| Tabla | Columnas y tipos seleccionados | Claves y restricciones |
| --- | --- | --- |
| `notification_notifications` | `id uuid`, `user_id uuid`, `type character varying(50)`, `title character varying(150)`, `message text` | `PK (id)` |

<figure class="database-figure">
  <img src="../../assets/images/database/v20/v20-notification.svg" alt="Diagrama PostgreSQL V20 de Notification" />
  <figcaption><strong>Notification · PostgreSQL V20.</strong> 1 tabla. El destinatario se persiste en user_id como referencia lógica a Identity and Access.</figcaption>
</figure>

### Diagrama central de base de datos

La vista general reúne las 29 tablas de los seis Bounded Contexts. Las vistas de detalle muestran las 235 columnas con sus tipos PostgreSQL. Los conteos excluyen el historial técnico de Flyway.

El catálogo de PostgreSQL 18.7 se reconstruyó en un entorno local con Flyway V1–V20 de Backend v1.0.1. En el esquema `public` se verificaron 29 PK, 20 FK, 16 restricciones UNIQUE, 63 CHECK, 187 columnas NOT NULL, 27 índices explícitos y ocho triggers definidos por el proyecto. Se comprobó la restauración del DDL completo y del DDL de importación, ambos sin datos. La verificación del modelo editable en Redgate identificó las 29 tablas y las 20 FK. Los SVG se construyeron desde el catálogo reconstruido para conservar los tipos PostgreSQL y las restricciones. La exportación gráfica de Redgate queda pendiente.

| Marca | Significado |
| --- | --- |
| PK, FK, UQ | Clave primaria, clave foránea y unicidad. Los grupos entre paréntesis indican claves compuestas. |
| UQ* | Índice único parcial. Su unicidad se aplica a las filas que cumplen el predicado. |
| NN, DF | Columna obligatoria y columna con valor por defecto. |
| CHECK, índices, triggers | Se muestra la cantidad por tabla. El DDL conserva los nombres, expresiones, predicados y acciones completos. |
| Flecha continua | FK física. Apunta desde la tabla referenciada hacia la tabla que contiene la FK. En las vistas de detalle el primer valor de cardinalidad indica cuántas filas puede referenciar una fila con FK. El segundo indica cuántas filas pueden referenciar la misma fila de destino. |
| L | Referencia lógica comprobada en el backend. PostgreSQL no impone su cardinalidad referencial. |

<figure class="database-sheet">
  <img src="../../assets/images/database/v20/v20-general.svg" alt="Diagrama PostgreSQL V20 de Modelo relacional general de ANITEC" />
  <figcaption><strong>Modelo relacional general de ANITEC · PostgreSQL V20.</strong> 29 tablas · 20 FK. Los diagramas de cada contexto amplían las columnas, cardinalidades y restricciones.</figcaption>
</figure>

#### Referencias lógicas representadas

| Origen | Destino lógico | Evidencia en Backend v1.0.1 |
| --- | --- | --- |
| `care_appointments.animal_id`, `care_records.animal_id` | `livestock_animals.id` | `CareService` consulta el animal mediante `LivestockQueries`. |
| `care_appointments.origin_attention_id` | `care_records.id` | `CareService.scheduleFollowUp` toma la atención que origina el control. |
| `livestock_inventory_capacity.owner_id`, `linking_capacity.vet_id` | `identity_accounts.id` | `LivestockService` y `LinkingService` actualizan capacidades con `accountId` recibido en eventos de suscripción. |
| `linking_invitations.farmer_id`, `linking_invitations.vet_id`, `linking_links.farmer_id`, `linking_links.vet_id` | `identity_accounts.id` | `LinkingService` consulta las identidades, valida al veterinario y conserva ambos identificadores al aceptar la invitación. |
| `subscriptions_subscriptions.account_id`, `subscriptions_payments.account_id` | `identity_accounts.id` | `SubscriptionService` habilita la suscripción desde el evento de cuenta y conserva la cuenta al iniciar el pago. |
| `subscriptions_payments.plan_id` | `subscriptions_plans.id` | `SubscriptionService` toma el identificador del plan seleccionado al iniciar el pago. |
| `notification_notifications.user_id` | `identity_accounts.id` | `NotificationService` persiste el destinatario de los eventos de aplicación. |

[DDL, fuentes editables y verificación del modelo PostgreSQL V20](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-report/tree/3b6f7bc0216df8152cc596f7d3c0b036797ede95/docs/architecture/database-v20) · [Modelo editable de Redgate Data Modeler con acceso autorizado](https://datamodeler.redgate-platform.com/model/TPyIWn6XPNURPzk8sjvcELHmKQlDtmEF).

### Diagrama histórico de base de datos

![Diseño histórico de la base de datos central de ANITEC](../../assets/images/database/anitec-central-database-diagram.png)

**Figura histórica.** El modelo central documenta el diseño de partida. Su fuente editable se conserva en `docs/architecture/anitec-central-database.erd`. La vista V20 y los diagramas de cada contexto documentan la estructura del release.

### Reglas transversales de persistencia

Una atención puede referenciar una cita mediante una FK nullable con restricción única (V12). Tratamientos, vacunas, versiones e indicaciones refieren el registro clínico con las reglas de integridad definidas en V4 y V19. V20 comprueba la relación estable entre fecha programada y creación, y mantiene la validación temporal para altas y reprogramaciones. Los catálogos de especies, planes y códigos conservan sus restricciones de identidad. En Android, los datos clínicos e inventario se consultan por HTTPS y el almacenamiento de sesión no habilita consulta offline de fichas.

[Migraciones V1–V20](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/tree/v1.0.1/src/main/resources/db/migration) · [Contrato OpenAPI v1.0.1](https://github.com/upc-pre-202620-1acc0238-13980-Novatick/anitec-platform/blob/v1.0.1/docs/api/openapi.yaml).

</div>
