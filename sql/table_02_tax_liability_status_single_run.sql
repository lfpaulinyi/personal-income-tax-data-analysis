-- Historical SQL coding sample (2019) | Luis Felipe de Aguilar Paulinyi
-- Review copy: fictional English schema/field names and synthetic taxpayer IDs.
-- Original comments translated into English; original query structure retained.
-- No taxpayer data or access credentials are included. Not an executable data release.

SELECT

/* TAXPAYER INFORMATION */
        /* individual_tax_returns.taxpayer_id as 'Taxpayer ID', */

/* TAX RETURN INFORMATION */
        avg(return_form_code),
        avg(tax_due),
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */

        SUM(total_taxable_income) as 'Taxable income',
        SUM(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(dependent_deduction) as 'Dependent deduction', 
        SUM(education_deduction) as 'Education deduction', 
        SUM(medical_deduction) as 'Medical expense deduction', 
        SUM(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(annual_tax_base) as 'Tax base', 
        SUM(tax_due) as 'Tax due',
        SUM(total_tax_paid) as 'Tax paid',
        SUM(tax_balance_payable) as 'Tax balance payable',
        SUM(tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(current_year_assets_and_rights) as 'Assets and rights', 
        SUM(current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns left join tax_data.return_deduction_details

on individual_tax_returns.return_id = return_deduction_details.return_id

/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and active_return_flag = 1                 /* Filter for active tax returns                                   */
    and individual_tax_returns.tax_due <= 0		/* Switch between income tax due > 0 and income tax due <= 0			    */

and individual_tax_returns.taxpayer_id != 'DEMO_ID_014'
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

GROUP BY individual_tax_returns.return_form_code

UNION

SELECT

/* TAXPAYER INFORMATION */
        /* individual_tax_returns.taxpayer_id as 'Taxpayer ID', */

/* TAX RETURN INFORMATION */
        avg(return_form_code),
        avg(tax_due),
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */

        SUM(total_taxable_income) as 'Taxable income',
        SUM(exclusively_taxed_income) as 'Income subject to exclusive taxation', 
        SUM(filer_exempt_income) as 'Exempt income', 
    /* DEDUCTIONS */

        SUM(return_deduction_details.public_pension_contributions) as 'Public pension contributions', 
        SUM(return_deduction_details.public_pension_accumulated_income) as 'Public pension contributions on accumulated income', 
        SUM(return_deduction_details.private_pension_contributions) as 'Private pension contributions', 
        SUM(dependent_deduction) as 'Dependent deduction', 
        SUM(education_deduction) as 'Education deduction', 
        SUM(medical_deduction) as 'Medical expense deduction', 
        SUM(cashbook_expense_deduction) as 'Cashbook expense deduction',     
        SUM(alimony_by_deed) as 'Alimony by deed',
        SUM(court_ordered_alimony) as 'Court-ordered alimony',
        SUM(court_ordered_alimony_accumulated_income) as 'Court-ordered alimony on accumulated income', 
        SUM(total_deductions) as 'Total deductions', /* Not relevant to the full tax return */

    /* TAX BASE AND TAX */
        SUM(annual_tax_base) as 'Tax base', 
        SUM(tax_due) as 'Tax due',
        SUM(total_tax_paid) as 'Tax paid',
        SUM(tax_balance_payable) as 'Tax balance payable',
        SUM(tax_refund) as 'Tax refund',

    /* ASSETS AND RIGHTS, DEBTS AND ENCUMBRANCES, GIFTS AND INHERITANCES */
        SUM(current_year_assets_and_rights) as 'Assets and rights', 
        SUM(current_year_debts_and_encumbrances) as 'Debts and encumbrances'

from tax_data.individual_tax_returns left join tax_data.return_deduction_details

on individual_tax_returns.return_id = return_deduction_details.return_id

/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and active_return_flag = 1                 /* Filter for active tax returns                                   */
    and individual_tax_returns.tax_due > 0		/* Switch between income tax due > 0 and income tax due <= 0			    */

and individual_tax_returns.taxpayer_id != 'DEMO_ID_014'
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

GROUP BY individual_tax_returns.return_form_code
