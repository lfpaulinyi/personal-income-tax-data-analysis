-- Historical SQL coding sample (2019) | Luis Felipe de Aguilar Paulinyi
-- Review copy: fictional English schema/field names and synthetic taxpayer IDs.
-- Original comments translated into English; original query structure retained.
-- No taxpayer data or access credentials are included. Not an executable data release.

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base <= 5724.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 5724.00  and annual_tax_base <= 11448.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 11448.00  and annual_tax_base <= 22896.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 22896.00  and annual_tax_base <= 34344.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 34344.00  and annual_tax_base <= 57240.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 57240.00  and annual_tax_base <= 80136.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 80136.00  and annual_tax_base <= 114480.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 114480.00  and annual_tax_base <= 171720.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
        and annual_tax_base > 171720.00  and annual_tax_base <= 228960.00 /*  */  
    
and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 228960.00  and annual_tax_base <= 343440.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 343440.00  and annual_tax_base <= 457920.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 457920.00  and annual_tax_base <= 686880.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 686880.00  and annual_tax_base <= 915840.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 915840.00  and annual_tax_base <= 1831680.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 1831680.00 and annual_tax_base <= 2747520.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 1831680.00 and annual_tax_base <= 2747520.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union 

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 2747520.00 and annual_tax_base <= 3663360.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code 

union

SELECT

/* TAXPAYER INFORMATION */
        /*individual_tax_returns.taxpayer_id as 'Taxpayer ID', 

/* TAX RETURN INFORMATION */    
        avg(demographics.individual_profiles.sex_code),
        avg(alpha.return_form_code), avg(annual_tax_base),
        count(alpha.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */ 
        SUM(alpha.total_taxable_income) as 'Taxable income',
        SUM(alpha.exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(alpha.filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(alpha.dependent_deduction) as 'Dependent deduction', 
        SUM(alpha.education_deduction) as 'Education deduction', 
        SUM(alpha.medical_deduction) as 'Medical expense deduction', 
        SUM(alpha.cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(alpha.total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(alpha.annual_tax_base) as 'Tax base', 
        SUM(alpha.tax_due) as 'Tax due',
        SUM(alpha.total_tax_paid) as 'Tax paid',
        SUM(alpha.tax_balance_payable) as 'Tax balance payable',
        SUM(alpha.tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(alpha.current_year_assets_and_rights) as 'Assets and rights', 
        SUM(alpha.current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns as 'alpha' 

left join tax_data.return_deduction_details

on alpha.return_id = return_deduction_details.return_id

left join demographics.individual_profiles
 
on alpha.filer_person_id = demographics.individual_profiles.person_id

/*left join tax_data.individual_tax_returns as 'beta'

on alpha.spouse_taxpayer_id = beta.taxpayer_id */

/* FILTERS */
where alpha.filing_year = 2019 /* Specify the desired filing year   */
    and alpha.active_return_flag = 1                 /* Filter for active tax returns   */

/* Minimum-wage bracket */
    and annual_tax_base > 3663360.00 /*  */

and alpha.taxpayer_id != 'DEMO_ID_046' and alpha.taxpayer_id != 'DEMO_ID_014'
and alpha.taxpayer_id != 'DEMO_ID_004'
and alpha.taxpayer_id != 'DEMO_ID_038'
and alpha.taxpayer_id != 'DEMO_ID_067'
and alpha.taxpayer_id != 'DEMO_ID_039'
and alpha.taxpayer_id != 'DEMO_ID_024'
and alpha.taxpayer_id != 'DEMO_ID_009'
and alpha.taxpayer_id != 'DEMO_ID_054'
and alpha.taxpayer_id != 'DEMO_ID_019'
and alpha.taxpayer_id != 'DEMO_ID_015'
and alpha.taxpayer_id != 'DEMO_ID_005'
and alpha.taxpayer_id != 'DEMO_ID_021'
and alpha.taxpayer_id != 'DEMO_ID_026'
and alpha.taxpayer_id != 'DEMO_ID_032'
and alpha.taxpayer_id != 'DEMO_ID_053'
and alpha.taxpayer_id != 'DEMO_ID_058'
and alpha.taxpayer_id != 'DEMO_ID_064'
and alpha.taxpayer_id != 'DEMO_ID_051'
and alpha.taxpayer_id != 'DEMO_ID_031'
and alpha.taxpayer_id != 'DEMO_ID_033'
and alpha.taxpayer_id != 'DEMO_ID_059'
and alpha.taxpayer_id != 'DEMO_ID_006'
and alpha.taxpayer_id != 'DEMO_ID_040'
and alpha.taxpayer_id != 'DEMO_ID_045'
and alpha.taxpayer_id != 'DEMO_ID_041'
and alpha.taxpayer_id != 'DEMO_ID_020'
and alpha.taxpayer_id != 'DEMO_ID_048'
and alpha.taxpayer_id != 'DEMO_ID_061'
and alpha.taxpayer_id != 'DEMO_ID_011'
and alpha.taxpayer_id != 'DEMO_ID_077'
and alpha.taxpayer_id != 'DEMO_ID_063'
and alpha.taxpayer_id != 'DEMO_ID_062'
and alpha.taxpayer_id != 'DEMO_ID_075'
and alpha.taxpayer_id != 'DEMO_ID_007'
and alpha.taxpayer_id != 'DEMO_ID_036'
and alpha.taxpayer_id != 'DEMO_ID_055'
and alpha.taxpayer_id != 'DEMO_ID_002'
and alpha.taxpayer_id != 'DEMO_ID_068'
and alpha.taxpayer_id != 'DEMO_ID_012'
and alpha.taxpayer_id != 'DEMO_ID_013'
and alpha.taxpayer_id != 'DEMO_ID_065'
and alpha.taxpayer_id != 'DEMO_ID_066'
and alpha.taxpayer_id != 'DEMO_ID_072'
and alpha.taxpayer_id != 'DEMO_ID_018'
and alpha.taxpayer_id != 'DEMO_ID_028'
and alpha.taxpayer_id != 'DEMO_ID_042'
and alpha.taxpayer_id != 'DEMO_ID_076'
and alpha.taxpayer_id != 'DEMO_ID_070'
and alpha.taxpayer_id != 'DEMO_ID_035'
and alpha.taxpayer_id != 'DEMO_ID_001'
and alpha.taxpayer_id != 'DEMO_ID_073'
and alpha.taxpayer_id != 'DEMO_ID_049'
and alpha.taxpayer_id != 'DEMO_ID_017'
and alpha.taxpayer_id != 'DEMO_ID_030'
and alpha.taxpayer_id != 'DEMO_ID_027'
and alpha.taxpayer_id != 'DEMO_ID_047'
and alpha.taxpayer_id != 'DEMO_ID_069'
and alpha.taxpayer_id != 'DEMO_ID_050'
and alpha.taxpayer_id != 'DEMO_ID_025'
and alpha.taxpayer_id != 'DEMO_ID_060'
and alpha.taxpayer_id != 'DEMO_ID_057'
and alpha.taxpayer_id != 'DEMO_ID_056'
and alpha.taxpayer_id != 'DEMO_ID_037'
and alpha.taxpayer_id != 'DEMO_ID_043'
and alpha.taxpayer_id != 'DEMO_ID_003'
and alpha.taxpayer_id != 'DEMO_ID_074'
and alpha.taxpayer_id != 'DEMO_ID_023'
and alpha.taxpayer_id != 'DEMO_ID_016'
and alpha.taxpayer_id != 'DEMO_ID_008'
and alpha.taxpayer_id != 'DEMO_ID_010'
and alpha.taxpayer_id != 'DEMO_ID_022'
and alpha.taxpayer_id != 'DEMO_ID_044'
and alpha.taxpayer_id != 'DEMO_ID_029'
and alpha.taxpayer_id != 'DEMO_ID_071'
and alpha.taxpayer_id != 'DEMO_ID_034'
and alpha.taxpayer_id != 'DEMO_ID_052'

group by demographics.individual_profiles.sex_code, alpha.return_form_code
