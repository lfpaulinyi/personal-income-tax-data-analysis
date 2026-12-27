-- Historical SQL coding sample (2019) | Luis Felipe de Aguilar Paulinyi
-- Review copy: fictional English schema/field names and synthetic taxpayer IDs.
-- Original comments translated into English; original query structure retained.
-- No taxpayer data or access credentials are included. Not an executable data release.

SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary <= 50000

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 50000 and individual_tax_returns.exempt_income_summary <= 100000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 100000 and individual_tax_returns.exempt_income_summary <= 200000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 200000 and individual_tax_returns.exempt_income_summary <= 300000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 300000 and individual_tax_returns.exempt_income_summary <= 400000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 400000 and individual_tax_returns.exempt_income_summary <= 500000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 500000 and individual_tax_returns.exempt_income_summary <= 600000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 600000 and individual_tax_returns.exempt_income_summary <= 800000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 800000 and individual_tax_returns.exempt_income_summary <= 1000000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 1000000 and individual_tax_returns.exempt_income_summary <= 1200000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 1200000 and individual_tax_returns.exempt_income_summary <= 1400000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 1400000 and individual_tax_returns.exempt_income_summary <= 1600000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 1600000 and individual_tax_returns.exempt_income_summary <= 1800000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 1800000 and individual_tax_returns.exempt_income_summary <= 2000000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 2000000 and individual_tax_returns.exempt_income_summary <= 2500000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 2500000 and individual_tax_returns.exempt_income_summary <= 3000000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 3000000 and individual_tax_returns.exempt_income_summary <= 3500000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 3500000 and individual_tax_returns.exempt_income_summary <= 4000000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 4000000 and individual_tax_returns.exempt_income_summary <= 4500000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 45000000 and individual_tax_returns.exempt_income_summary <= 5000000 

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ---------------------- */
union
/* ---------------------- */
SELECT
        count (DISTINCT individual_tax_returns.taxpayer_id) as 'Taxpayer ID', /* */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(individual_tax_returns.return_form_code) as 'Return form type', 
        avg(filer_exempt_income) as 'sort key',
        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 
        sum(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        sum(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        sum(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        sum(dependent_deduction) as 'Dependent deduction', 
        sum(education_deduction) as 'Education deduction', 
        sum(medical_deduction) as 'Medical expense deduction', 
        sum(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        sum(alimony_by_deed) as 'Alimony by deed',
        sum(court_ordered_alimony) as 'Court-ordered alimony',
        sum(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        sum(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */
        sum(annual_tax_base) as 'Tax base', 
        sum(tax_due) as 'Tax due',
        sum(total_tax_paid) as 'Tax paid',
        sum(tax_balance_payable) as 'Tax balance payable',
        sum(tax_refund) as 'Tax refund',
        sum(current_year_assets_and_rights) as 'Assets and rights', 
        sum(current_year_debts_and_encumbrances) as 'Debts and encumbrances',
        sum(exempt_income_amount) as 'Gifts and inheritances'
from tax_data.individual_tax_returns 
left join tax_data.return_deduction_details
on individual_tax_returns.return_id = return_deduction_details.return_id
left join exempt_income_items
on individual_tax_returns.return_id = exempt_income_items.return_id
and individual_tax_returns.filing_year = exempt_income_items.filing_year
and individual_tax_returns.taxpayer_id = exempt_income_items.taxpayer_id
/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
    and exempt_income_type_code = 49
    and individual_tax_returns.exempt_income_summary > 50000000  

and individual_tax_returns.taxpayer_id != 'DEMO_ID_046'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_004'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_038'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_067'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_039'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_024'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_009'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_054'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_019'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_015'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_005'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_021'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_026'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_032'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_053'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_058'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_064'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_051'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_031'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_033'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_059'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_006'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_040'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_045'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_041'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_020'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_048'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_061'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_011'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_077'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_063'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_062'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_075'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_007'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_036'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_055'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_002'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_068'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_012'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_013'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_065'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_066'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_072'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_018'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_028'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_042'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_076'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_070'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_035'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_001'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_073'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_049'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_017'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_030'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_027'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_047'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_069'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_050'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_025'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_060'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_057'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_056'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_037'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_043'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_003'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_074'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_023'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_016'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_008'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_010'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_022'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_044'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_029'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_071'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_034'
and individual_tax_returns.taxpayer_id != 'DEMO_ID_052'

group by individual_tax_returns.return_form_code 

/* ----------------------
union
/* ---------------------- */
