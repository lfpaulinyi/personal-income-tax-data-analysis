-- Historical SQL coding sample (2019) | Luis Felipe de Aguilar Paulinyi
-- Review copy: fictional English schema/field names and synthetic taxpayer IDs.
-- Original comments translated into English; original query structure retained.
-- No taxpayer data or access credentials are included. Not an executable data release.

SELECT

/* TAXPAYER INFORMATION */
        /* individual_tax_returns.taxpayer_id as 'Taxpayer ID', */

/* TAX RETURN INFORMATION */
        count(individual_tax_returns.return_form_code) as 'Return form type', 
        /*individual_tax_returns.filing_year as 'Filing year',

/* FINANCIAL AMOUNTS */
    
    /* INCOME */

        sum(filer_income_from_legal_entities), 
        sum(income_from_individuals_and_abroad), 
        sum(rural_activity_income), 
        sum(dependent_income_from_legal_entities), 
        sum(filer_accumulated_income_total), 
        sum(dependent_accumulated_income_total),
        sum(total_taxable_income_active)  
         

from tax_data.individual_tax_returns left join tax_data.return_deduction_details

on individual_tax_returns.return_id = return_deduction_details.return_id

/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and active_return_flag = 1                 /* Filter for active tax returns                                   */
/*    and individual_tax_returns.return_form_code = 2         /* Choose 1 = full tax return, 2 = simplified tax return    */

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

group by individual_tax_returns.return_form_code
