flowchart TD
%% USER ONBOARDING
U1[Visitor] --> U2[Register / Login]
U2 --> U3[Connect Wallet]
U3 --> U4[KYC/AML Verification]
U4 --> Dashboard[User Dashboard]

    %% PROJECT SUBMISSION
    Dashboard --> PC1[Project Creator Dashboard]
    PC1 --> PC2[Submit Project Form + Documents]
    PC2 --> PC3[Optional: Assign Manager]
    PC3 --> AdminReview[Admin Reviews Submission]

    %% ADMIN SCREENING
    AdminReview -->|Approved| PS1[Project Published]
    AdminReview -->|Rejected| PS2[Feedback to Creator]
    PS2 --> PC1

    %% COMMUNITY VOTING PATH
    PS1 --> Voting{Is Treasury Funded Project?}
    Voting -->|Yes| V1[Enter DAO Voting Pool]
    V1 --> V2[Token-based Community Voting]
    V2 --> V3[Top Projects Selected for Treasury]
    V3 --> TreasuryFund[Treasury Funds Project]

    %% INDIVIDUAL INVESTOR PATH
    PS1 -->|Individual Investment| I1[Investors Browse Projects]
    Voting -->|No - Individual Investment| I1
    I1 --> I2[Choose Equity or Debt Option]
    I2 --> I3[Investment Agreement]
    I3 --> I4[Funds Sent to Escrow Contract]

    %% MERGE TREASURY AND INDIVIDUAL PATHS
    TreasuryFund --> E1[Project Execution Phase]
    I4 --> E1

    %% ESCROW AND MILESTONE MANAGEMENT
    E1 --> E2[Define Project Milestones]
    E2 --> M1{Milestone Reached?}
    M1 -->|Yes| M2[Investor/Admin Confirms Milestone]
    M2 --> M3[Release Funds from Escrow]
    M3 --> M4{More Milestones?}
    M4 -->|Yes| E2
    M4 -->|No| ProjectComplete[Project Completed]

    %% DISPUTE HANDLING
    M1 -->|No/Dispute| D1{Dispute Raised?}
    D1 -->|Yes| D2[Arbitrator or DAO Resolves Dispute]
    D2 -->|Favor Project| M3
    D2 -->|Favor Investor| RefundProcess[Refund to Investor]
    D1 -->|No| Wait[Await Milestone Completion]
    Wait --> M1

    %% FUND DISBURSEMENT
    M3 --> F1[Funds to Project Creator]
    F1 --> F2[Choose Crypto or Fiat Payout]
    F2 -->|Crypto| F3[Direct Wallet Transfer]
    F2 -->|Fiat| F4[Mobile Money / Bank Transfer]
    F3 --> F5[Update Investor Dashboard]
    F4 --> F5

    %% PROJECT COMPLETION
    ProjectComplete --> ROI[Calculate ROI for Investors]
    ROI --> F5
    RefundProcess --> F5

    %% ADMIN PORTAL
    AdminPanel[Admin Portal] --> A1[User Management & KYC Status]
    AdminPanel --> A2[Project Moderation & Analytics]
    AdminPanel --> A3[Platform Settings & DAO Configuration]
    AdminPanel --> A4[Dispute Resolution Management]

    %% EXTERNAL INTEGRATIONS
    U4 -.-> KYC[KYC/AML Service]
    U3 -.-> Wallet[Crypto Wallets]
    PC2 -.-> Storage[IPFS/S3 Document Storage]
    F4 -.-> Payment[Mpesa/Banking APIs]
    D2 -.-> Arbitrator[External Arbitration Service]

    %% PROFESSIONAL STYLING
    classDef userFlow fill:#f8fafc,stroke:#3b82f6,stroke-width:2px,color:#1e293b
    classDef adminFlow fill:#fefce8,stroke:#eab308,stroke-width:2px,color:#1e293b
    classDef escrowFlow fill:#f0fdf4,stroke:#22c55e,stroke-width:2px,color:#1e293b
    classDef disputeFlow fill:#fef2f2,stroke:#ef4444,stroke-width:2px,color:#1e293b
    classDef externalService fill:#faf5ff,stroke:#8b5cf6,stroke-width:2px,stroke-dasharray: 5 5,color:#1e293b
    classDef decision fill:#f1f5f9,stroke:#64748b,stroke-width:3px,color:#0f172a
    classDef critical fill:#fef2f2,stroke:#dc2626,stroke-width:3px,color:#0f172a

    %% APPLY PROFESSIONAL STYLES
    class U1,U2,U3,U4,Dashboard,PC1,PC2,PC3,I1,I2,I3,F5 userFlow
    class AdminReview,AdminPanel,A1,A2,A3,A4,PS1,PS2 adminFlow
    class E1,E2,M1,M2,M3,M4,I4,TreasuryFund,F1,F2,F3,F4,ProjectComplete,ROI escrowFlow
    class D1,D2,Wait,RefundProcess disputeFlow
    class KYC,Wallet,Storage,Payment,Arbitrator externalService
    class Voting,M1,D1 decision
    class AdminReview,D2 critical
