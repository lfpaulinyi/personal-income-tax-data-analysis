-- Historical SQL coding sample (2019) | Luis Felipe de Aguilar Paulinyi
-- Review copy: fictional English schema/field names and synthetic taxpayer IDs.
-- Original comments translated into English; original query structure retained.
-- No taxpayer data or access credentials are included. Not an executable data release.

/* GIFTS AND INHERITANCES*/

select  
avg(exempt_income_items.return_form_code),
avg(annual_tax_base),
sum(exempt_income_amount)

from tax_data.exempt_income_items left join tax_data.individual_tax_returns

on  exempt_income_items.return_id = individual_tax_returns.return_id

left join demographics.individual_profiles
 
on exempt_income_items.filer_person_id = demographics.individual_profiles.person_id

where exempt_income_items.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and exempt_income_items.active_return_flag = 1  
/*    and demographics.individual_profiles.sex_code < 0 		/* Select sex code: 1 = male, 2 = female, <0 = not reported		*/
    and exempt_income_type_code = 49



/* Tax base bracket */
    and annual_tax_base <= 22847.76    /*  */

and exempt_income_items.taxpayer_id != 'DEMO_ID_014' and exempt_income_items.taxpayer_id != 'DEMO_ID_046'
and exempt_income_items.taxpayer_id != 'DEMO_ID_004'
and exempt_income_items.taxpayer_id != 'DEMO_ID_038'
and exempt_income_items.taxpayer_id != 'DEMO_ID_067'
and exempt_income_items.taxpayer_id != 'DEMO_ID_039'
and exempt_income_items.taxpayer_id != 'DEMO_ID_024'
and exempt_income_items.taxpayer_id != 'DEMO_ID_009'
and exempt_income_items.taxpayer_id != 'DEMO_ID_054'
and exempt_income_items.taxpayer_id != 'DEMO_ID_019'
and exempt_income_items.taxpayer_id != 'DEMO_ID_015'
and exempt_income_items.taxpayer_id != 'DEMO_ID_005'
and exempt_income_items.taxpayer_id != 'DEMO_ID_021'
and exempt_income_items.taxpayer_id != 'DEMO_ID_026'
and exempt_income_items.taxpayer_id != 'DEMO_ID_032'
and exempt_income_items.taxpayer_id != 'DEMO_ID_053'
and exempt_income_items.taxpayer_id != 'DEMO_ID_058'
and exempt_income_items.taxpayer_id != 'DEMO_ID_064'
and exempt_income_items.taxpayer_id != 'DEMO_ID_051'
and exempt_income_items.taxpayer_id != 'DEMO_ID_031'
and exempt_income_items.taxpayer_id != 'DEMO_ID_033'
and exempt_income_items.taxpayer_id != 'DEMO_ID_059'
and exempt_income_items.taxpayer_id != 'DEMO_ID_006'
and exempt_income_items.taxpayer_id != 'DEMO_ID_040'
and exempt_income_items.taxpayer_id != 'DEMO_ID_045'
and exempt_income_items.taxpayer_id != 'DEMO_ID_041'
and exempt_income_items.taxpayer_id != 'DEMO_ID_020'
and exempt_income_items.taxpayer_id != 'DEMO_ID_048'
and exempt_income_items.taxpayer_id != 'DEMO_ID_061'
and exempt_income_items.taxpayer_id != 'DEMO_ID_011'
and exempt_income_items.taxpayer_id != 'DEMO_ID_077'
and exempt_income_items.taxpayer_id != 'DEMO_ID_063'
and exempt_income_items.taxpayer_id != 'DEMO_ID_062'
and exempt_income_items.taxpayer_id != 'DEMO_ID_075'
and exempt_income_items.taxpayer_id != 'DEMO_ID_007'
and exempt_income_items.taxpayer_id != 'DEMO_ID_036'
and exempt_income_items.taxpayer_id != 'DEMO_ID_055'
and exempt_income_items.taxpayer_id != 'DEMO_ID_002'
and exempt_income_items.taxpayer_id != 'DEMO_ID_068'
and exempt_income_items.taxpayer_id != 'DEMO_ID_012'
and exempt_income_items.taxpayer_id != 'DEMO_ID_013'
and exempt_income_items.taxpayer_id != 'DEMO_ID_065'
and exempt_income_items.taxpayer_id != 'DEMO_ID_066'
and exempt_income_items.taxpayer_id != 'DEMO_ID_072'
and exempt_income_items.taxpayer_id != 'DEMO_ID_018'
and exempt_income_items.taxpayer_id != 'DEMO_ID_028'
and exempt_income_items.taxpayer_id != 'DEMO_ID_042'
and exempt_income_items.taxpayer_id != 'DEMO_ID_076'
and exempt_income_items.taxpayer_id != 'DEMO_ID_070'
and exempt_income_items.taxpayer_id != 'DEMO_ID_035'
and exempt_income_items.taxpayer_id != 'DEMO_ID_001'
and exempt_income_items.taxpayer_id != 'DEMO_ID_073'
and exempt_income_items.taxpayer_id != 'DEMO_ID_049'
and exempt_income_items.taxpayer_id != 'DEMO_ID_017'
and exempt_income_items.taxpayer_id != 'DEMO_ID_030'
and exempt_income_items.taxpayer_id != 'DEMO_ID_027'
and exempt_income_items.taxpayer_id != 'DEMO_ID_047'
and exempt_income_items.taxpayer_id != 'DEMO_ID_069'
and exempt_income_items.taxpayer_id != 'DEMO_ID_050'
and exempt_income_items.taxpayer_id != 'DEMO_ID_025'
and exempt_income_items.taxpayer_id != 'DEMO_ID_060'
and exempt_income_items.taxpayer_id != 'DEMO_ID_057'
and exempt_income_items.taxpayer_id != 'DEMO_ID_056'
and exempt_income_items.taxpayer_id != 'DEMO_ID_037'
and exempt_income_items.taxpayer_id != 'DEMO_ID_043'
and exempt_income_items.taxpayer_id != 'DEMO_ID_003'
and exempt_income_items.taxpayer_id != 'DEMO_ID_074'
and exempt_income_items.taxpayer_id != 'DEMO_ID_023'
and exempt_income_items.taxpayer_id != 'DEMO_ID_016'
and exempt_income_items.taxpayer_id != 'DEMO_ID_008'
and exempt_income_items.taxpayer_id != 'DEMO_ID_010'
and exempt_income_items.taxpayer_id != 'DEMO_ID_022'
and exempt_income_items.taxpayer_id != 'DEMO_ID_044'
and exempt_income_items.taxpayer_id != 'DEMO_ID_029'
and exempt_income_items.taxpayer_id != 'DEMO_ID_071'
and exempt_income_items.taxpayer_id != 'DEMO_ID_034'
and exempt_income_items.taxpayer_id != 'DEMO_ID_052'

group by exempt_income_items.return_form_code

union

/* GIFTS AND INHERITANCES*/

select  
avg(exempt_income_items.return_form_code),
avg(annual_tax_base),
sum(exempt_income_amount)

from tax_data.exempt_income_items left join tax_data.individual_tax_returns

on  exempt_income_items.return_id = individual_tax_returns.return_id

left join demographics.individual_profiles
 
on exempt_income_items.filer_person_id = demographics.individual_profiles.person_id

where exempt_income_items.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and exempt_income_items.active_return_flag = 1  
/*    and demographics.individual_profiles.sex_code < 0 		/* Select sex code: 1 = male, 2 = female, <0 = not reported		*/
    and exempt_income_type_code = 49



/* Tax base bracket */
    and annual_tax_base > 22847.76 and annual_tax_base <= 33919.80 /*  */


and exempt_income_items.taxpayer_id != 'DEMO_ID_014' and exempt_income_items.taxpayer_id != 'DEMO_ID_046'
and exempt_income_items.taxpayer_id != 'DEMO_ID_004'
and exempt_income_items.taxpayer_id != 'DEMO_ID_038'
and exempt_income_items.taxpayer_id != 'DEMO_ID_067'
and exempt_income_items.taxpayer_id != 'DEMO_ID_039'
and exempt_income_items.taxpayer_id != 'DEMO_ID_024'
and exempt_income_items.taxpayer_id != 'DEMO_ID_009'
and exempt_income_items.taxpayer_id != 'DEMO_ID_054'
and exempt_income_items.taxpayer_id != 'DEMO_ID_019'
and exempt_income_items.taxpayer_id != 'DEMO_ID_015'
and exempt_income_items.taxpayer_id != 'DEMO_ID_005'
and exempt_income_items.taxpayer_id != 'DEMO_ID_021'
and exempt_income_items.taxpayer_id != 'DEMO_ID_026'
and exempt_income_items.taxpayer_id != 'DEMO_ID_032'
and exempt_income_items.taxpayer_id != 'DEMO_ID_053'
and exempt_income_items.taxpayer_id != 'DEMO_ID_058'
and exempt_income_items.taxpayer_id != 'DEMO_ID_064'
and exempt_income_items.taxpayer_id != 'DEMO_ID_051'
and exempt_income_items.taxpayer_id != 'DEMO_ID_031'
and exempt_income_items.taxpayer_id != 'DEMO_ID_033'
and exempt_income_items.taxpayer_id != 'DEMO_ID_059'
and exempt_income_items.taxpayer_id != 'DEMO_ID_006'
and exempt_income_items.taxpayer_id != 'DEMO_ID_040'
and exempt_income_items.taxpayer_id != 'DEMO_ID_045'
and exempt_income_items.taxpayer_id != 'DEMO_ID_041'
and exempt_income_items.taxpayer_id != 'DEMO_ID_020'
and exempt_income_items.taxpayer_id != 'DEMO_ID_048'
and exempt_income_items.taxpayer_id != 'DEMO_ID_061'
and exempt_income_items.taxpayer_id != 'DEMO_ID_011'
and exempt_income_items.taxpayer_id != 'DEMO_ID_077'
and exempt_income_items.taxpayer_id != 'DEMO_ID_063'
and exempt_income_items.taxpayer_id != 'DEMO_ID_062'
and exempt_income_items.taxpayer_id != 'DEMO_ID_075'
and exempt_income_items.taxpayer_id != 'DEMO_ID_007'
and exempt_income_items.taxpayer_id != 'DEMO_ID_036'
and exempt_income_items.taxpayer_id != 'DEMO_ID_055'
and exempt_income_items.taxpayer_id != 'DEMO_ID_002'
and exempt_income_items.taxpayer_id != 'DEMO_ID_068'
and exempt_income_items.taxpayer_id != 'DEMO_ID_012'
and exempt_income_items.taxpayer_id != 'DEMO_ID_013'
and exempt_income_items.taxpayer_id != 'DEMO_ID_065'
and exempt_income_items.taxpayer_id != 'DEMO_ID_066'
and exempt_income_items.taxpayer_id != 'DEMO_ID_072'
and exempt_income_items.taxpayer_id != 'DEMO_ID_018'
and exempt_income_items.taxpayer_id != 'DEMO_ID_028'
and exempt_income_items.taxpayer_id != 'DEMO_ID_042'
and exempt_income_items.taxpayer_id != 'DEMO_ID_076'
and exempt_income_items.taxpayer_id != 'DEMO_ID_070'
and exempt_income_items.taxpayer_id != 'DEMO_ID_035'
and exempt_income_items.taxpayer_id != 'DEMO_ID_001'
and exempt_income_items.taxpayer_id != 'DEMO_ID_073'
and exempt_income_items.taxpayer_id != 'DEMO_ID_049'
and exempt_income_items.taxpayer_id != 'DEMO_ID_017'
and exempt_income_items.taxpayer_id != 'DEMO_ID_030'
and exempt_income_items.taxpayer_id != 'DEMO_ID_027'
and exempt_income_items.taxpayer_id != 'DEMO_ID_047'
and exempt_income_items.taxpayer_id != 'DEMO_ID_069'
and exempt_income_items.taxpayer_id != 'DEMO_ID_050'
and exempt_income_items.taxpayer_id != 'DEMO_ID_025'
and exempt_income_items.taxpayer_id != 'DEMO_ID_060'
and exempt_income_items.taxpayer_id != 'DEMO_ID_057'
and exempt_income_items.taxpayer_id != 'DEMO_ID_056'
and exempt_income_items.taxpayer_id != 'DEMO_ID_037'
and exempt_income_items.taxpayer_id != 'DEMO_ID_043'
and exempt_income_items.taxpayer_id != 'DEMO_ID_003'
and exempt_income_items.taxpayer_id != 'DEMO_ID_074'
and exempt_income_items.taxpayer_id != 'DEMO_ID_023'
and exempt_income_items.taxpayer_id != 'DEMO_ID_016'
and exempt_income_items.taxpayer_id != 'DEMO_ID_008'
and exempt_income_items.taxpayer_id != 'DEMO_ID_010'
and exempt_income_items.taxpayer_id != 'DEMO_ID_022'
and exempt_income_items.taxpayer_id != 'DEMO_ID_044'
and exempt_income_items.taxpayer_id != 'DEMO_ID_029'
and exempt_income_items.taxpayer_id != 'DEMO_ID_071'
and exempt_income_items.taxpayer_id != 'DEMO_ID_034'
and exempt_income_items.taxpayer_id != 'DEMO_ID_052'

group by exempt_income_items.return_form_code

union

/* GIFTS AND INHERITANCES*/

select  
avg(exempt_income_items.return_form_code),
avg(annual_tax_base),
sum(exempt_income_amount)

from tax_data.exempt_income_items left join tax_data.individual_tax_returns

on  exempt_income_items.return_id = individual_tax_returns.return_id

left join demographics.individual_profiles
 
on exempt_income_items.filer_person_id = demographics.individual_profiles.person_id

where exempt_income_items.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and exempt_income_items.active_return_flag = 1  
/*    and demographics.individual_profiles.sex_code < 0 		/* Select sex code: 1 = male, 2 = female, <0 = not reported		*/
    and exempt_income_type_code = 49



/* Tax base bracket */
    and annual_tax_base > 33919.80 and annual_tax_base <= 45012.60 /*  */


and exempt_income_items.taxpayer_id != 'DEMO_ID_014' and exempt_income_items.taxpayer_id != 'DEMO_ID_046'
and exempt_income_items.taxpayer_id != 'DEMO_ID_004'
and exempt_income_items.taxpayer_id != 'DEMO_ID_038'
and exempt_income_items.taxpayer_id != 'DEMO_ID_067'
and exempt_income_items.taxpayer_id != 'DEMO_ID_039'
and exempt_income_items.taxpayer_id != 'DEMO_ID_024'
and exempt_income_items.taxpayer_id != 'DEMO_ID_009'
and exempt_income_items.taxpayer_id != 'DEMO_ID_054'
and exempt_income_items.taxpayer_id != 'DEMO_ID_019'
and exempt_income_items.taxpayer_id != 'DEMO_ID_015'
and exempt_income_items.taxpayer_id != 'DEMO_ID_005'
and exempt_income_items.taxpayer_id != 'DEMO_ID_021'
and exempt_income_items.taxpayer_id != 'DEMO_ID_026'
and exempt_income_items.taxpayer_id != 'DEMO_ID_032'
and exempt_income_items.taxpayer_id != 'DEMO_ID_053'
and exempt_income_items.taxpayer_id != 'DEMO_ID_058'
and exempt_income_items.taxpayer_id != 'DEMO_ID_064'
and exempt_income_items.taxpayer_id != 'DEMO_ID_051'
and exempt_income_items.taxpayer_id != 'DEMO_ID_031'
and exempt_income_items.taxpayer_id != 'DEMO_ID_033'
and exempt_income_items.taxpayer_id != 'DEMO_ID_059'
and exempt_income_items.taxpayer_id != 'DEMO_ID_006'
and exempt_income_items.taxpayer_id != 'DEMO_ID_040'
and exempt_income_items.taxpayer_id != 'DEMO_ID_045'
and exempt_income_items.taxpayer_id != 'DEMO_ID_041'
and exempt_income_items.taxpayer_id != 'DEMO_ID_020'
and exempt_income_items.taxpayer_id != 'DEMO_ID_048'
and exempt_income_items.taxpayer_id != 'DEMO_ID_061'
and exempt_income_items.taxpayer_id != 'DEMO_ID_011'
and exempt_income_items.taxpayer_id != 'DEMO_ID_077'
and exempt_income_items.taxpayer_id != 'DEMO_ID_063'
and exempt_income_items.taxpayer_id != 'DEMO_ID_062'
and exempt_income_items.taxpayer_id != 'DEMO_ID_075'
and exempt_income_items.taxpayer_id != 'DEMO_ID_007'
and exempt_income_items.taxpayer_id != 'DEMO_ID_036'
and exempt_income_items.taxpayer_id != 'DEMO_ID_055'
and exempt_income_items.taxpayer_id != 'DEMO_ID_002'
and exempt_income_items.taxpayer_id != 'DEMO_ID_068'
and exempt_income_items.taxpayer_id != 'DEMO_ID_012'
and exempt_income_items.taxpayer_id != 'DEMO_ID_013'
and exempt_income_items.taxpayer_id != 'DEMO_ID_065'
and exempt_income_items.taxpayer_id != 'DEMO_ID_066'
and exempt_income_items.taxpayer_id != 'DEMO_ID_072'
and exempt_income_items.taxpayer_id != 'DEMO_ID_018'
and exempt_income_items.taxpayer_id != 'DEMO_ID_028'
and exempt_income_items.taxpayer_id != 'DEMO_ID_042'
and exempt_income_items.taxpayer_id != 'DEMO_ID_076'
and exempt_income_items.taxpayer_id != 'DEMO_ID_070'
and exempt_income_items.taxpayer_id != 'DEMO_ID_035'
and exempt_income_items.taxpayer_id != 'DEMO_ID_001'
and exempt_income_items.taxpayer_id != 'DEMO_ID_073'
and exempt_income_items.taxpayer_id != 'DEMO_ID_049'
and exempt_income_items.taxpayer_id != 'DEMO_ID_017'
and exempt_income_items.taxpayer_id != 'DEMO_ID_030'
and exempt_income_items.taxpayer_id != 'DEMO_ID_027'
and exempt_income_items.taxpayer_id != 'DEMO_ID_047'
and exempt_income_items.taxpayer_id != 'DEMO_ID_069'
and exempt_income_items.taxpayer_id != 'DEMO_ID_050'
and exempt_income_items.taxpayer_id != 'DEMO_ID_025'
and exempt_income_items.taxpayer_id != 'DEMO_ID_060'
and exempt_income_items.taxpayer_id != 'DEMO_ID_057'
and exempt_income_items.taxpayer_id != 'DEMO_ID_056'
and exempt_income_items.taxpayer_id != 'DEMO_ID_037'
and exempt_income_items.taxpayer_id != 'DEMO_ID_043'
and exempt_income_items.taxpayer_id != 'DEMO_ID_003'
and exempt_income_items.taxpayer_id != 'DEMO_ID_074'
and exempt_income_items.taxpayer_id != 'DEMO_ID_023'
and exempt_income_items.taxpayer_id != 'DEMO_ID_016'
and exempt_income_items.taxpayer_id != 'DEMO_ID_008'
and exempt_income_items.taxpayer_id != 'DEMO_ID_010'
and exempt_income_items.taxpayer_id != 'DEMO_ID_022'
and exempt_income_items.taxpayer_id != 'DEMO_ID_044'
and exempt_income_items.taxpayer_id != 'DEMO_ID_029'
and exempt_income_items.taxpayer_id != 'DEMO_ID_071'
and exempt_income_items.taxpayer_id != 'DEMO_ID_034'
and exempt_income_items.taxpayer_id != 'DEMO_ID_052'

group by exempt_income_items.return_form_code

union

/* GIFTS AND INHERITANCES*/

select  
avg(exempt_income_items.return_form_code),
avg(annual_tax_base),
sum(exempt_income_amount)

from tax_data.exempt_income_items left join tax_data.individual_tax_returns

on  exempt_income_items.return_id = individual_tax_returns.return_id

left join demographics.individual_profiles
 
on exempt_income_items.filer_person_id = demographics.individual_profiles.person_id

where exempt_income_items.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and exempt_income_items.active_return_flag = 1  
/*    and demographics.individual_profiles.sex_code < 0 		/* Select sex code: 1 = male, 2 = female, <0 = not reported		*/
    and exempt_income_type_code = 49



/* Tax base bracket */
    and annual_tax_base > 45012.60 and annual_tax_base <= 55976.16 /*  */


and exempt_income_items.taxpayer_id != 'DEMO_ID_014' and exempt_income_items.taxpayer_id != 'DEMO_ID_046'
and exempt_income_items.taxpayer_id != 'DEMO_ID_004'
and exempt_income_items.taxpayer_id != 'DEMO_ID_038'
and exempt_income_items.taxpayer_id != 'DEMO_ID_067'
and exempt_income_items.taxpayer_id != 'DEMO_ID_039'
and exempt_income_items.taxpayer_id != 'DEMO_ID_024'
and exempt_income_items.taxpayer_id != 'DEMO_ID_009'
and exempt_income_items.taxpayer_id != 'DEMO_ID_054'
and exempt_income_items.taxpayer_id != 'DEMO_ID_019'
and exempt_income_items.taxpayer_id != 'DEMO_ID_015'
and exempt_income_items.taxpayer_id != 'DEMO_ID_005'
and exempt_income_items.taxpayer_id != 'DEMO_ID_021'
and exempt_income_items.taxpayer_id != 'DEMO_ID_026'
and exempt_income_items.taxpayer_id != 'DEMO_ID_032'
and exempt_income_items.taxpayer_id != 'DEMO_ID_053'
and exempt_income_items.taxpayer_id != 'DEMO_ID_058'
and exempt_income_items.taxpayer_id != 'DEMO_ID_064'
and exempt_income_items.taxpayer_id != 'DEMO_ID_051'
and exempt_income_items.taxpayer_id != 'DEMO_ID_031'
and exempt_income_items.taxpayer_id != 'DEMO_ID_033'
and exempt_income_items.taxpayer_id != 'DEMO_ID_059'
and exempt_income_items.taxpayer_id != 'DEMO_ID_006'
and exempt_income_items.taxpayer_id != 'DEMO_ID_040'
and exempt_income_items.taxpayer_id != 'DEMO_ID_045'
and exempt_income_items.taxpayer_id != 'DEMO_ID_041'
and exempt_income_items.taxpayer_id != 'DEMO_ID_020'
and exempt_income_items.taxpayer_id != 'DEMO_ID_048'
and exempt_income_items.taxpayer_id != 'DEMO_ID_061'
and exempt_income_items.taxpayer_id != 'DEMO_ID_011'
and exempt_income_items.taxpayer_id != 'DEMO_ID_077'
and exempt_income_items.taxpayer_id != 'DEMO_ID_063'
and exempt_income_items.taxpayer_id != 'DEMO_ID_062'
and exempt_income_items.taxpayer_id != 'DEMO_ID_075'
and exempt_income_items.taxpayer_id != 'DEMO_ID_007'
and exempt_income_items.taxpayer_id != 'DEMO_ID_036'
and exempt_income_items.taxpayer_id != 'DEMO_ID_055'
and exempt_income_items.taxpayer_id != 'DEMO_ID_002'
and exempt_income_items.taxpayer_id != 'DEMO_ID_068'
and exempt_income_items.taxpayer_id != 'DEMO_ID_012'
and exempt_income_items.taxpayer_id != 'DEMO_ID_013'
and exempt_income_items.taxpayer_id != 'DEMO_ID_065'
and exempt_income_items.taxpayer_id != 'DEMO_ID_066'
and exempt_income_items.taxpayer_id != 'DEMO_ID_072'
and exempt_income_items.taxpayer_id != 'DEMO_ID_018'
and exempt_income_items.taxpayer_id != 'DEMO_ID_028'
and exempt_income_items.taxpayer_id != 'DEMO_ID_042'
and exempt_income_items.taxpayer_id != 'DEMO_ID_076'
and exempt_income_items.taxpayer_id != 'DEMO_ID_070'
and exempt_income_items.taxpayer_id != 'DEMO_ID_035'
and exempt_income_items.taxpayer_id != 'DEMO_ID_001'
and exempt_income_items.taxpayer_id != 'DEMO_ID_073'
and exempt_income_items.taxpayer_id != 'DEMO_ID_049'
and exempt_income_items.taxpayer_id != 'DEMO_ID_017'
and exempt_income_items.taxpayer_id != 'DEMO_ID_030'
and exempt_income_items.taxpayer_id != 'DEMO_ID_027'
and exempt_income_items.taxpayer_id != 'DEMO_ID_047'
and exempt_income_items.taxpayer_id != 'DEMO_ID_069'
and exempt_income_items.taxpayer_id != 'DEMO_ID_050'
and exempt_income_items.taxpayer_id != 'DEMO_ID_025'
and exempt_income_items.taxpayer_id != 'DEMO_ID_060'
and exempt_income_items.taxpayer_id != 'DEMO_ID_057'
and exempt_income_items.taxpayer_id != 'DEMO_ID_056'
and exempt_income_items.taxpayer_id != 'DEMO_ID_037'
and exempt_income_items.taxpayer_id != 'DEMO_ID_043'
and exempt_income_items.taxpayer_id != 'DEMO_ID_003'
and exempt_income_items.taxpayer_id != 'DEMO_ID_074'
and exempt_income_items.taxpayer_id != 'DEMO_ID_023'
and exempt_income_items.taxpayer_id != 'DEMO_ID_016'
and exempt_income_items.taxpayer_id != 'DEMO_ID_008'
and exempt_income_items.taxpayer_id != 'DEMO_ID_010'
and exempt_income_items.taxpayer_id != 'DEMO_ID_022'
and exempt_income_items.taxpayer_id != 'DEMO_ID_044'
and exempt_income_items.taxpayer_id != 'DEMO_ID_029'
and exempt_income_items.taxpayer_id != 'DEMO_ID_071'
and exempt_income_items.taxpayer_id != 'DEMO_ID_034'
and exempt_income_items.taxpayer_id != 'DEMO_ID_052'

group by exempt_income_items.return_form_code

union

/* GIFTS AND INHERITANCES*/

select  
avg(exempt_income_items.return_form_code),
avg(annual_tax_base),
sum(exempt_income_amount)

from tax_data.exempt_income_items left join tax_data.individual_tax_returns

on  exempt_income_items.return_id = individual_tax_returns.return_id

left join demographics.individual_profiles
 
on exempt_income_items.filer_person_id = demographics.individual_profiles.person_id

where exempt_income_items.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and exempt_income_items.active_return_flag = 1  
/*    and demographics.individual_profiles.sex_code < 0 		/* Select sex code: 1 = male, 2 = female, <0 = not reported		*/
    and exempt_income_type_code = 49



/* Tax base bracket */
   and annual_tax_base > 55976.16 /*  */


and exempt_income_items.taxpayer_id != 'DEMO_ID_014' and exempt_income_items.taxpayer_id != 'DEMO_ID_046'
and exempt_income_items.taxpayer_id != 'DEMO_ID_004'
and exempt_income_items.taxpayer_id != 'DEMO_ID_038'
and exempt_income_items.taxpayer_id != 'DEMO_ID_067'
and exempt_income_items.taxpayer_id != 'DEMO_ID_039'
and exempt_income_items.taxpayer_id != 'DEMO_ID_024'
and exempt_income_items.taxpayer_id != 'DEMO_ID_009'
and exempt_income_items.taxpayer_id != 'DEMO_ID_054'
and exempt_income_items.taxpayer_id != 'DEMO_ID_019'
and exempt_income_items.taxpayer_id != 'DEMO_ID_015'
and exempt_income_items.taxpayer_id != 'DEMO_ID_005'
and exempt_income_items.taxpayer_id != 'DEMO_ID_021'
and exempt_income_items.taxpayer_id != 'DEMO_ID_026'
and exempt_income_items.taxpayer_id != 'DEMO_ID_032'
and exempt_income_items.taxpayer_id != 'DEMO_ID_053'
and exempt_income_items.taxpayer_id != 'DEMO_ID_058'
and exempt_income_items.taxpayer_id != 'DEMO_ID_064'
and exempt_income_items.taxpayer_id != 'DEMO_ID_051'
and exempt_income_items.taxpayer_id != 'DEMO_ID_031'
and exempt_income_items.taxpayer_id != 'DEMO_ID_033'
and exempt_income_items.taxpayer_id != 'DEMO_ID_059'
and exempt_income_items.taxpayer_id != 'DEMO_ID_006'
and exempt_income_items.taxpayer_id != 'DEMO_ID_040'
and exempt_income_items.taxpayer_id != 'DEMO_ID_045'
and exempt_income_items.taxpayer_id != 'DEMO_ID_041'
and exempt_income_items.taxpayer_id != 'DEMO_ID_020'
and exempt_income_items.taxpayer_id != 'DEMO_ID_048'
and exempt_income_items.taxpayer_id != 'DEMO_ID_061'
and exempt_income_items.taxpayer_id != 'DEMO_ID_011'
and exempt_income_items.taxpayer_id != 'DEMO_ID_077'
and exempt_income_items.taxpayer_id != 'DEMO_ID_063'
and exempt_income_items.taxpayer_id != 'DEMO_ID_062'
and exempt_income_items.taxpayer_id != 'DEMO_ID_075'
and exempt_income_items.taxpayer_id != 'DEMO_ID_007'
and exempt_income_items.taxpayer_id != 'DEMO_ID_036'
and exempt_income_items.taxpayer_id != 'DEMO_ID_055'
and exempt_income_items.taxpayer_id != 'DEMO_ID_002'
and exempt_income_items.taxpayer_id != 'DEMO_ID_068'
and exempt_income_items.taxpayer_id != 'DEMO_ID_012'
and exempt_income_items.taxpayer_id != 'DEMO_ID_013'
and exempt_income_items.taxpayer_id != 'DEMO_ID_065'
and exempt_income_items.taxpayer_id != 'DEMO_ID_066'
and exempt_income_items.taxpayer_id != 'DEMO_ID_072'
and exempt_income_items.taxpayer_id != 'DEMO_ID_018'
and exempt_income_items.taxpayer_id != 'DEMO_ID_028'
and exempt_income_items.taxpayer_id != 'DEMO_ID_042'
and exempt_income_items.taxpayer_id != 'DEMO_ID_076'
and exempt_income_items.taxpayer_id != 'DEMO_ID_070'
and exempt_income_items.taxpayer_id != 'DEMO_ID_035'
and exempt_income_items.taxpayer_id != 'DEMO_ID_001'
and exempt_income_items.taxpayer_id != 'DEMO_ID_073'
and exempt_income_items.taxpayer_id != 'DEMO_ID_049'
and exempt_income_items.taxpayer_id != 'DEMO_ID_017'
and exempt_income_items.taxpayer_id != 'DEMO_ID_030'
and exempt_income_items.taxpayer_id != 'DEMO_ID_027'
and exempt_income_items.taxpayer_id != 'DEMO_ID_047'
and exempt_income_items.taxpayer_id != 'DEMO_ID_069'
and exempt_income_items.taxpayer_id != 'DEMO_ID_050'
and exempt_income_items.taxpayer_id != 'DEMO_ID_025'
and exempt_income_items.taxpayer_id != 'DEMO_ID_060'
and exempt_income_items.taxpayer_id != 'DEMO_ID_057'
and exempt_income_items.taxpayer_id != 'DEMO_ID_056'
and exempt_income_items.taxpayer_id != 'DEMO_ID_037'
and exempt_income_items.taxpayer_id != 'DEMO_ID_043'
and exempt_income_items.taxpayer_id != 'DEMO_ID_003'
and exempt_income_items.taxpayer_id != 'DEMO_ID_074'
and exempt_income_items.taxpayer_id != 'DEMO_ID_023'
and exempt_income_items.taxpayer_id != 'DEMO_ID_016'
and exempt_income_items.taxpayer_id != 'DEMO_ID_008'
and exempt_income_items.taxpayer_id != 'DEMO_ID_010'
and exempt_income_items.taxpayer_id != 'DEMO_ID_022'
and exempt_income_items.taxpayer_id != 'DEMO_ID_044'
and exempt_income_items.taxpayer_id != 'DEMO_ID_029'
and exempt_income_items.taxpayer_id != 'DEMO_ID_071'
and exempt_income_items.taxpayer_id != 'DEMO_ID_034'
and exempt_income_items.taxpayer_id != 'DEMO_ID_052'

group by exempt_income_items.return_form_code
