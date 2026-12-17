
-- Hospital dimension
CREATE TABLE analytical_tables.dim_hospital AS
SELECT DISTINCT ON (hospital_id)
    hospital_id,
    hospital_name,
    county,
    ownership_type,
    hospital_type
FROM clean.hospital_quarterly
ORDER BY hospital_id, reporting_quarter DESC;


-- Quarter dimension
CREATE TABLE analytical_tables.dim_quarter AS
SELECT DISTINCT
    reporting_quarter,
    LEFT(reporting_quarter::TEXT, 4) AS reporting_year,
    RIGHT(reporting_quarter::TEXT, 1) AS quarter
FROM clean.hospital_quarterly;


CREATE TABLE analytical_tables.fact_hospital_quarterly AS
SELECT
    hospital_id,
    reporting_quarter,

    -- Operational measures
    staffed_beds,
    total_discharges,
    ltc_discharges,
    total_inpatient_days,
    ltc_inpatient_days,
    total_outpatient_visits,

    -- Capitation revenue
    medicare_capitation_revenue,
    medi_cal_capitation_revenue,
    county_capitation_revenue,
    third_party_capitation_revenue,
    total_capitation_revenue,

    -- Net patient revenue by payer
    medicare_net_revenue,
    medicare_managed_care_net_revenue,
    medi_cal_net_revenue,
    medi_cal_managed_care_net_revenue,
    county_net_revenue,
    county_managed_care_net_revenue,
    third_party_net_revenue,
    third_party_managed_care_net_revenue,
    indigent_net_revenue,
    other_net_revenue,
    total_net_patient_revenue,

    -- Other financial measures
    bad_debt,
    total_revenue_deductions,
    other_operating_revenue,
    total_operating_expenses,
    operating_depreciation_amortization,
    physician_compensation,
    net_nonoperating_revenue,

    -- Calculated financial measures
    total_net_patient_revenue + other_operating_revenue
        AS operating_revenue,

    (total_net_patient_revenue + other_operating_revenue)
        - total_operating_expenses
        AS operating_income,

    CASE
        WHEN total_net_patient_revenue + other_operating_revenue = 0
        THEN NULL
        ELSE
            (
                (
                    (total_net_patient_revenue + other_operating_revenue)
                    - total_operating_expenses
                )
                / (total_net_patient_revenue + other_operating_revenue)
            ) * 100
    END AS operating_margin_pct

FROM clean.hospital_quarterly;

--verify count
SELECT COUNT(*) AS total_hospitals,
       COUNT(DISTINCT hospital_id) AS unique_hospitals
FROM analytical_tables.dim_hospital;

SELECT 'dim_quarter' AS table_name, COUNT(*) AS total_records
FROM analytical_tables.dim_quarter

UNION ALL

SELECT 'fact_hospital_quarterly', COUNT(*)
FROM analytical_tables.fact_hospital_quarterly;
