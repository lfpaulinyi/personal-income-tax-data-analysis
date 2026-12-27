-- Historical SQL coding sample (2019) | Luis Felipe de Aguilar Paulinyi
-- Review copy: fictional English schema/field names and synthetic taxpayer IDs.
-- Original comments translated into English; original query structure retained.
-- No taxpayer data or access credentials are included. Not an executable data release.

/* GIFTS AND INHERITANCES*/

select  
    avg(return_form_code) as 'Return form type',
    avg(demographics.individual_profiles.municipality_code) as 'Municipality',
    sum(exempt_income_amount)

from exempt_income_items
left join demographics.individual_profiles
on exempt_income_items.filer_person_id = demographics.individual_profiles.person_id

where filing_year = 2019 /* Specify the desired filing year                                  */ 
    and active_return_flag = 1   
    and exempt_income_type_code = 49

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

group by demographics.individual_profiles.municipality_code,return_form_code
