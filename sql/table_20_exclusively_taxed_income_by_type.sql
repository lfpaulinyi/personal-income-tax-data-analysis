-- Historical SQL coding sample (2019) | Luis Felipe de Aguilar Paulinyi
-- Review copy: fictional English schema/field names and synthetic taxpayer IDs.
-- Original comments translated into English; original query structure retained.
-- No taxpayer data or access credentials are included. Not an executable data release.

SELECT


/* TAX RETURN INFORMATION */
        avg(exclusively_taxed_income_type_code),
        avg(individual_tax_returns.return_form_code),
        count(individual_tax_returns.return_form_code) as 'Return form type', 

/* FINANCIAL AMOUNTS */
    
    /* INCOME */

        sum(total_taxable_income) as 'Taxable income',
        sum(exclusively_taxed_income-(exclusively_taxed_income-exclusively_taxed_income_item_amount)) as 'Income subject to exclusive taxation', 
        sum(filer_exempt_income) as 'Exempt income', 

from tax_data.individual_tax_returns left join tax_data.return_deduction_details

on individual_tax_returns.return_id = return_deduction_details.return_id

left join tax_data.exclusively_taxed_income_items

on individual_tax_returns.return_id = exclusively_taxed_income_items.return_id 

/* FILTERS */
where individual_tax_returns.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and individual_tax_returns.active_return_flag = 1                 /* Filter for active tax returns                                   */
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

GROUP BY individual_tax_returns.return_form_code, exclusively_taxed_income_type_code




/* --------------------------------------------------------------------------
OLD CODE
This section was retained because of the differences between the variables
exclusively_taxed_income_item_amount -> from the table exclusively_taxed_income_items and
exclusively_taxed_income_summary_legacy -> from the table individual_tax_returns
The code above was the way I found to solve the problem, avoiding
double counting in the column exclusively_taxed_income,
----------------------------------------------------------------------------- */

select 

avg(exclusively_taxed_income_type_code),
avg(return_form_code),
sum(exclusively_taxed_income_item_amount) 

from tax_data.exclusively_taxed_income_items

where filing_year = 2019
and active_return_flag = 1     
    
and taxpayer_id != 'DEMO_ID_014'
and taxpayer_id != 'DEMO_ID_046'
and taxpayer_id != 'DEMO_ID_004'
and taxpayer_id != 'DEMO_ID_038'
and taxpayer_id != 'DEMO_ID_067'
and taxpayer_id != 'DEMO_ID_039'
and taxpayer_id != 'DEMO_ID_024'
and taxpayer_id != 'DEMO_ID_009'
and taxpayer_id != 'DEMO_ID_054'
and taxpayer_id != 'DEMO_ID_019'
and taxpayer_id != 'DEMO_ID_015'
and taxpayer_id != 'DEMO_ID_005'
and taxpayer_id != 'DEMO_ID_021'
and taxpayer_id != 'DEMO_ID_026'
and taxpayer_id != 'DEMO_ID_032'
and taxpayer_id != 'DEMO_ID_053'
and taxpayer_id != 'DEMO_ID_058'
and taxpayer_id != 'DEMO_ID_064'
and taxpayer_id != 'DEMO_ID_051'
and taxpayer_id != 'DEMO_ID_031'
and taxpayer_id != 'DEMO_ID_033'
and taxpayer_id != 'DEMO_ID_059'
and taxpayer_id != 'DEMO_ID_006'
and taxpayer_id != 'DEMO_ID_040'
and taxpayer_id != 'DEMO_ID_045'
and taxpayer_id != 'DEMO_ID_041'
and taxpayer_id != 'DEMO_ID_020'
and taxpayer_id != 'DEMO_ID_048'
and taxpayer_id != 'DEMO_ID_061'
and taxpayer_id != 'DEMO_ID_011'
and taxpayer_id != 'DEMO_ID_077'
and taxpayer_id != 'DEMO_ID_063'
and taxpayer_id != 'DEMO_ID_062'
and taxpayer_id != 'DEMO_ID_075'
and taxpayer_id != 'DEMO_ID_007'
and taxpayer_id != 'DEMO_ID_036'
and taxpayer_id != 'DEMO_ID_055'
and taxpayer_id != 'DEMO_ID_002'
and taxpayer_id != 'DEMO_ID_068'
and taxpayer_id != 'DEMO_ID_012'
and taxpayer_id != 'DEMO_ID_013'
and taxpayer_id != 'DEMO_ID_065'
and taxpayer_id != 'DEMO_ID_066'
and taxpayer_id != 'DEMO_ID_072'
and taxpayer_id != 'DEMO_ID_018'
and taxpayer_id != 'DEMO_ID_028'
and taxpayer_id != 'DEMO_ID_042'
and taxpayer_id != 'DEMO_ID_076'
and taxpayer_id != 'DEMO_ID_070'
and taxpayer_id != 'DEMO_ID_035'
and taxpayer_id != 'DEMO_ID_001'
and taxpayer_id != 'DEMO_ID_073'
and taxpayer_id != 'DEMO_ID_049'
and taxpayer_id != 'DEMO_ID_017'
and taxpayer_id != 'DEMO_ID_030'
and taxpayer_id != 'DEMO_ID_027'
and taxpayer_id != 'DEMO_ID_047'
and taxpayer_id != 'DEMO_ID_069'
and taxpayer_id != 'DEMO_ID_050'
and taxpayer_id != 'DEMO_ID_025'
and taxpayer_id != 'DEMO_ID_060'
and taxpayer_id != 'DEMO_ID_057'
and taxpayer_id != 'DEMO_ID_056'
and taxpayer_id != 'DEMO_ID_037'
and taxpayer_id != 'DEMO_ID_043'
and taxpayer_id != 'DEMO_ID_003'
and taxpayer_id != 'DEMO_ID_074'
and taxpayer_id != 'DEMO_ID_023'
and taxpayer_id != 'DEMO_ID_016'
and taxpayer_id != 'DEMO_ID_008'
and taxpayer_id != 'DEMO_ID_010'
and taxpayer_id != 'DEMO_ID_022'
and taxpayer_id != 'DEMO_ID_044'
and taxpayer_id != 'DEMO_ID_029'
and taxpayer_id != 'DEMO_ID_071'
and taxpayer_id != 'DEMO_ID_034'
and taxpayer_id != 'DEMO_ID_052'

                              
group by tax_data.exclusively_taxed_income_items.exclusively_taxed_income_type_code, return_form_code
