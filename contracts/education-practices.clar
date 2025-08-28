;; Education and Best Practices Contract
;; Manages educational resources, certifications, and knowledge sharing

;; Constants
(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u500))
(define-constant ERR-RESOURCE-NOT-FOUND (err u501))
(define-constant ERR-CERTIFICATION-NOT-FOUND (err u502))
(define-constant ERR-INVALID-INPUT (err u503))
(define-constant ERR-INVALID-STATUS (err u504))
(define-constant ERR-INVALID-RATING (err u505))
(define-constant ERR-ALREADY-ENROLLED (err u506))
(define-constant ERR-NOT-ENROLLED (err u507))
(define-constant ERR-COURSE-FULL (err u508))

;; Data Variables
(define-data-var next-resource-id uint u1)
(define-data-var next-certification-id uint u1)
(define-data-var next-course-id uint u1)
(define-data-var next-research-id uint u1)
(define-data-var total-resources uint u0)
(define-data-var total-certified-beekeepers uint u0)

;; Data Maps
(define-map educational-resources
  { resource-id: uint }
  {
    title: (string-ascii 200),
    author: principal,
    resource-type: (string-ascii 30),
    category: (string-ascii 50),
    difficulty-level: (string-ascii 20),
    content-summary: (string-ascii 500),
    tags: (list 10 (string-ascii 30)),
    creation-date: uint,
    last-updated: uint,
    view-count: uint,
    rating-total: uint,
    rating-count: uint,
    status: (string-ascii 20),
    language: (string-ascii 20),
    estimated-duration: uint
  }
)

(define-map certifications
  { certification-id: uint }
  {
    certification-name: (string-ascii 100),
    issuing-authority: (string-ascii 100),
    description: (string-ascii 500),
    requirements: (list 10 (string-ascii 100)),
    validity-period-months: uint,
    certification-fee: uint,
    prerequisites: (list 5 uint),
    skill-areas: (list 10 (string-ascii 50)),
    assessment-criteria: (string-ascii 500),
    status: (string-ascii 20)
  }
)

(define-map beekeeper-certifications
  { beekeeper: principal, certification-id: uint }
  {
    issue-date: uint,
    expiry-date: uint,
    score-achieved: uint,
    assessor: principal,
    certificate-number: (string-ascii 50),
    status: (string-ascii 20),
    renewal-count: uint,
    notes: (string-ascii 300)
  }
)

(define-map training-courses
  { course-id: uint }
  {
    course-name: (string-ascii 150),
    instructor: principal,
    description: (string-ascii 500),
    course-type: (string-ascii 30),
    duration-hours: uint,
    max-participants: uint,
    current-enrollment: uint,
    start-date: uint,
    end-date: uint,
    location: (string-ascii 100),
    course-fee: uint,
    materials-included: (list 10 (string-ascii 50)),
    learning-objectives: (list 10 (string-ascii 100)),
    status: (string-ascii 20)
  }
)

(define-map course-enrollments
  { course-id: uint, participant: principal }
  {
    enrollment-date: uint,
    completion-status: (string-ascii 20),
    completion-date: uint,
    final-score: uint,
    attendance-rate: uint,
    feedback-rating: uint,
    feedback-comments: (string-ascii 400),
    certificate-issued: bool
  }
)

(define-map best-practices
  { practice-id: uint }
  {
    practice-title: (string-ascii 150),
    contributor: principal,
    category: (string-ascii 50),
    practice-description: (string-ascii 800),
    implementation-steps: (list 10 (string-ascii 200)),
    benefits: (string-ascii 400),
    potential-risks: (string-ascii 300),
    seasonal-considerations: (string-ascii 300),
    equipment-needed: (list 10 (string-ascii 50)),
    cost-estimate: uint,
    difficulty-level: (string-ascii 20),
    success-rate: uint,
    adoption-count: uint,
    rating-total: uint,
    rating-count: uint,
    verification-status: (string-ascii 20)
  }
)

(define-map research-findings
  { research-id: uint }
  {
    research-title: (string-ascii 200),
    researcher: principal,
    research-type: (string-ascii 30),
    publication-date: uint,
    abstract: (string-ascii 800),
    methodology: (string-ascii 500),
    key-findings: (list 10 (string-ascii 200)),
    practical-applications: (string-ascii 500),
    peer-review-status: (string-ascii 20),
    citations-count: uint,
    relevance-score: uint,
    geographic-scope: (string-ascii 100),
    funding-source: (string-ascii 100),
    status: (string-ascii 20)
  }
)

(define-map knowledge-sharing-sessions
  { session-id: uint }
  {
    session-title: (string-ascii 150),
    organizer: principal,
    session-date: uint,
    duration-minutes: uint,
    session-type: (string-ascii 30),
    topic-areas: (list 5 (string-ascii 50)),
    participants: (list 20 principal),
    key-discussions: (string-ascii 600),
    action-items: (list 10 (string-ascii 150)),
    follow-up-date: uint,
    session-rating: uint,
    materials-shared: (list 10 uint),
    status: (string-ascii 20)
  }
)

(define-map practice-counter uint uint)
(define-map session-counter uint uint)

;; Authorization Functions
(define-private (is-contract-owner)
  (is-eq tx-sender CONTRACT-OWNER)
)

(define-private (is-resource-author (resource-id uint))
  (match (map-get? educational-resources { resource-id: resource-id })
    resource-data (is-eq tx-sender (get author resource-data))
    false
  )
)

(define-private (is-course-instructor (course-id uint))
  (match (map-get? training-courses { course-id: course-id })
    course-data (is-eq tx-sender (get instructor course-data))
    false
  )
)

;; Validation Functions
(define-private (is-valid-difficulty-level (level (string-ascii 20)))
  (or (is-eq level "beginner")
      (is-eq level "intermediate")
      (is-eq level "advanced")
      (is-eq level "expert"))
)

(define-private (is-valid-resource-type (type (string-ascii 30)))
  (or (is-eq type "article")
      (is-eq type "video")
      (is-eq type "guide")
      (is-eq type "checklist")
      (is-eq type "template")
      (is-eq type "research-paper"))
)

(define-private (is-valid-rating (rating uint))
  (and (>= rating u1) (<= rating u5))
)

(define-private (is-valid-status (status (string-ascii 20)))
  (or (is-eq status "active")
      (is-eq status "inactive")
      (is-eq status "pending")
      (is-eq status "archived"))
)

(define-private (is-valid-completion-status (status (string-ascii 20)))
  (or (is-eq status "enrolled")
      (is-eq status "in-progress")
      (is-eq status "completed")
      (is-eq status "dropped"))
)

;; Public Functions

;; Create educational resource
(define-public (create-educational-resource
  (title (string-ascii 200))
  (resource-type (string-ascii 30))
  (category (string-ascii 50))
  (difficulty-level (string-ascii 20))
  (content-summary (string-ascii 500))
  (tags (list 10 (string-ascii 30)))
  (language (string-ascii 20))
  (estimated-duration uint))
  (let ((resource-id (var-get next-resource-id)))
    (asserts! (> (len title) u0) ERR-INVALID-INPUT)
    (asserts! (is-valid-resource-type resource-type) ERR-INVALID-INPUT)
    (asserts! (is-valid-difficulty-level difficulty-level) ERR-INVALID-INPUT)
    (asserts! (> (len content-summary) u0) ERR-INVALID-INPUT)

    (map-set educational-resources
      { resource-id: resource-id }
      {
        title: title,
        author: tx-sender,
        resource-type: resource-type,
        category: category,
        difficulty-level: difficulty-level,
        content-summary: content-summary,
        tags: tags,
        creation-date: block-height,
        last-updated: block-height,
        view-count: u0,
        rating-total: u0,
        rating-count: u0,
        status: "active",
        language: language,
        estimated-duration: estimated-duration
      }
    )

    (var-set next-resource-id (+ resource-id u1))
    (var-set total-resources (+ (var-get total-resources) u1))

    (ok resource-id)
  )
)

;; Create certification program
(define-public (create-certification
  (certification-name (string-ascii 100))
  (issuing-authority (string-ascii 100))
  (description (string-ascii 500))
  (requirements (list 10 (string-ascii 100)))
  (validity-period-months uint)
  (certification-fee uint)
  (prerequisites (list 5 uint))
  (skill-areas (list 10 (string-ascii 50)))
  (assessment-criteria (string-ascii 500)))
  (let ((certification-id (var-get next-certification-id)))
    (asserts! (is-contract-owner) ERR-NOT-AUTHORIZED)
    (asserts! (> (len certification-name) u0) ERR-INVALID-INPUT)
    (asserts! (> (len issuing-authority) u0) ERR-INVALID-INPUT)
    (asserts! (and (>= validity-period-months u6) (<= validity-period-months u60)) ERR-INVALID-INPUT)

    (map-set certifications
      { certification-id: certification-id }
      {
        certification-name: certification-name,
        issuing-authority: issuing-authority,
        description: description,
        requirements: requirements,
        validity-period-months: validity-period-months,
        certification-fee: certification-fee,
        prerequisites: prerequisites,
        skill-areas: skill-areas,
        assessment-criteria: assessment-criteria,
        status: "active"
      }
    )

    (var-set next-certification-id (+ certification-id u1))

    (ok certification-id)
  )
)

;; Issue certification to beekeeper
(define-public (issue-certification
  (beekeeper principal)
  (certification-id uint)
  (score-achieved uint)
  (certificate-number (string-ascii 50))
  (notes (string-ascii 300)))
  (let ((cert-data (unwrap! (map-get? certifications { certification-id: certification-id }) ERR-CERTIFICATION-NOT-FOUND)))
    (asserts! (is-contract-owner) ERR-NOT-AUTHORIZED)
    (asserts! (and (>= score-achieved u0) (<= score-achieved u100)) ERR-INVALID-INPUT)
    (asserts! (> (len certificate-number) u0) ERR-INVALID-INPUT)

    (map-set beekeeper-certifications
      { beekeeper: beekeeper, certification-id: certification-id }
      {
        issue-date: block-height,
        expiry-date: (+ block-height (* (get validity-period-months cert-data) u144)),
        score-achieved: score-achieved,
        assessor: tx-sender,
        certificate-number: certificate-number,
        status: "active",
        renewal-count: u0,
        notes: notes
      }
    )

    (var-set total-certified-beekeepers (+ (var-get total-certified-beekeepers) u1))

    (ok true)
  )
)

;; Create training course
(define-public (create-training-course
  (course-name (string-ascii 150))
  (description (string-ascii 500))
  (course-type (string-ascii 30))
  (duration-hours uint)
  (max-participants uint)
  (start-date uint)
  (end-date uint)
  (location (string-ascii 100))
  (course-fee uint)
  (materials-included (list 10 (string-ascii 50)))
  (learning-objectives (list 10 (string-ascii 100))))
  (let ((course-id (var-get next-course-id)))
    (asserts! (> (len course-name) u0) ERR-INVALID-INPUT)
    (asserts! (> duration-hours u0) ERR-INVALID-INPUT)
    (asserts! (> max-participants u0) ERR-INVALID-INPUT)
    (asserts! (> start-date block-height) ERR-INVALID-INPUT)
    (asserts! (> end-date start-date) ERR-INVALID-INPUT)

    (map-set training-courses
      { course-id: course-id }
      {
        course-name: course-name,
        instructor: tx-sender,
        description: description,
        course-type: course-type,
        duration-hours: duration-hours,
        max-participants: max-participants,
        current-enrollment: u0,
        start-date: start-date,
        end-date: end-date,
        location: location,
        course-fee: course-fee,
        materials-included: materials-included,
        learning-objectives: learning-objectives,
        status: "active"
      }
    )

    (var-set next-course-id (+ course-id u1))

    (ok course-id)
  )
)

;; Enroll in training course
(define-public (enroll-in-course (course-id uint))
  (let ((course-data (unwrap! (map-get? training-courses { course-id: course-id }) ERR-RESOURCE-NOT-FOUND)))
    (asserts! (is-eq (get status course-data) "active") ERR-INVALID-STATUS)
    (asserts! (< (get current-enrollment course-data) (get max-participants course-data)) ERR-COURSE-FULL)
    (asserts! (is-none (map-get? course-enrollments { course-id: course-id, participant: tx-sender })) ERR-ALREADY-ENROLLED)

    (map-set course-enrollments
      { course-id: course-id, participant: tx-sender }
      {
        enrollment-date: block-height,
        completion-status: "enrolled",
        completion-date: u0,
        final-score: u0,
        attendance-rate: u0,
        feedback-rating: u0,
        feedback-comments: "",
        certificate-issued: false
      }
    )

    ;; Update course enrollment count
    (map-set training-courses
      { course-id: course-id }
      (merge course-data { current-enrollment: (+ (get current-enrollment course-data) u1) })
    )

    (ok true)
  )
)

;; Submit best practice
(define-public (submit-best-practice
  (practice-title (string-ascii 150))
  (category (string-ascii 50))
  (practice-description (string-ascii 800))
  (implementation-steps (list 10 (string-ascii 200)))
  (benefits (string-ascii 400))
  (potential-risks (string-ascii 300))
  (seasonal-considerations (string-ascii 300))
  (equipment-needed (list 10 (string-ascii 50)))
  (cost-estimate uint)
  (difficulty-level (string-ascii 20)))
  (let ((practice-id (default-to u0 (map-get? practice-counter u0))))
    (asserts! (> (len practice-title) u0) ERR-INVALID-INPUT)
    (asserts! (> (len practice-description) u0) ERR-INVALID-INPUT)
    (asserts! (is-valid-difficulty-level difficulty-level) ERR-INVALID-INPUT)

    (map-set best-practices
      { practice-id: (+ practice-id u1) }
      {
        practice-title: practice-title,
        contributor: tx-sender,
        category: category,
        practice-description: practice-description,
        implementation-steps: implementation-steps,
        benefits: benefits,
        potential-risks: potential-risks,
        seasonal-considerations: seasonal-considerations,
        equipment-needed: equipment-needed,
        cost-estimate: cost-estimate,
        difficulty-level: difficulty-level,
        success-rate: u0,
        adoption-count: u0,
        rating-total: u0,
        rating-count: u0,
        verification-status: "pending"
      }
    )

    (map-set practice-counter u0 (+ practice-id u1))

    (ok (+ practice-id u1))
  )
)

;; Rate educational resource
(define-public (rate-resource (resource-id uint) (rating uint))
  (let ((resource-data (unwrap! (map-get? educational-resources { resource-id: resource-id }) ERR-RESOURCE-NOT-FOUND)))
    (asserts! (is-valid-rating rating) ERR-INVALID-RATING)

    (map-set educational-resources
      { resource-id: resource-id }
      (merge resource-data {
        rating-total: (+ (get rating-total resource-data) rating),
        rating-count: (+ (get rating-count resource-data) u1),
        view-count: (+ (get view-count resource-data) u1)
      })
    )

    (ok true)
  )
)

;; Complete course
(define-public (complete-course (course-id uint) (participant principal) (final-score uint) (attendance-rate uint))
  (let ((enrollment-data (unwrap! (map-get? course-enrollments { course-id: course-id, participant: participant }) ERR-NOT-ENROLLED)))
    (asserts! (is-course-instructor course-id) ERR-NOT-AUTHORIZED)
    (asserts! (and (>= final-score u0) (<= final-score u100)) ERR-INVALID-INPUT)
    (asserts! (and (>= attendance-rate u0) (<= attendance-rate u100)) ERR-INVALID-INPUT)

    (map-set course-enrollments
      { course-id: course-id, participant: participant }
      (merge enrollment-data {
        completion-status: "completed",
        completion-date: block-height,
        final-score: final-score,
        attendance-rate: attendance-rate,
        certificate-issued: (>= final-score u70)
      })
    )

    (ok true)
  )
)

;; Read-only Functions

;; Get educational resource
(define-read-only (get-educational-resource (resource-id uint))
  (map-get? educational-resources { resource-id: resource-id })
)

;; Get certification
(define-read-only (get-certification (certification-id uint))
  (map-get? certifications { certification-id: certification-id })
)

;; Get beekeeper certification
(define-read-only (get-beekeeper-certification (beekeeper principal) (certification-id uint))
  (map-get? beekeeper-certifications { beekeeper: beekeeper, certification-id: certification-id })
)

;; Get training course
(define-read-only (get-training-course (course-id uint))
  (map-get? training-courses { course-id: course-id })
)

;; Get course enrollment
(define-read-only (get-course-enrollment (course-id uint) (participant principal))
  (map-get? course-enrollments { course-id: course-id, participant: participant })
)

;; Get best practice
(define-read-only (get-best-practice (practice-id uint))
  (map-get? best-practices { practice-id: practice-id })
)

;; Get research finding
(define-read-only (get-research-finding (research-id uint))
  (map-get? research-findings { research-id: research-id })
)

;; Get total resources
(define-read-only (get-total-resources)
  (var-get total-resources)
)

;; Get total certified beekeepers
(define-read-only (get-total-certified-beekeepers)
  (var-get total-certified-beekeepers)
)

;; Get next resource ID
(define-read-only (get-next-resource-id)
  (var-get next-resource-id)
)

;; Get next certification ID
(define-read-only (get-next-certification-id)
  (var-get next-certification-id)
)

;; Get next course ID
(define-read-only (get-next-course-id)
  (var-get next-course-id)
)
