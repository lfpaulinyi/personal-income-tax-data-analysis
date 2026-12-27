-- Historical SQL coding sample (2019) | Luis Felipe de Aguilar Paulinyi
-- Review copy: fictional English schema/field names and synthetic taxpayer IDs.
-- Original comments translated into English; original query structure retained.
-- No taxpayer data or access credentials are included. Not an executable data release.

/* GIFTS AND INHERITANCES*/

select  sum(exempt_income_amount)

from tax_data.exempt_income_items left join tax_data.individual_tax_returns

on  exempt_income_items.return_id = individual_tax_returns.return_id

left join demographics.individual_profiles
 
on exempt_income_items.filer_person_id = demographics.individual_profiles.person_id

where exempt_income_items.filing_year = 2019 /* Specify the desired filing year                                  */ 
    and exempt_income_items.active_return_flag = 1  
    and demographics.individual_profiles.sex_code = 2 		/* Select sex code: 1 = male, 2 = female, <0 = not reported		*/
    and exempt_income_type_code = 49
    and exempt_income_items.return_form_code = 1         /* Choose 1 = full tax return, 2 = simplified tax return    */





/* Minimum-wage bracket */
   and annual_tax_base <= 5724.00 /*  */
/*   and annual_tax_base > 5724.00  and annual_tax_base <= 11448.00 /*  */
/*    and annual_tax_base > 11448.00  and annual_tax_base <= 22896.00 /*  */
/*    and annual_tax_base > 22896.00  and annual_tax_base <= 34344.00 /*  */
/*    and annual_tax_base > 34344.00  and annual_tax_base <= 57240.00 /*  */
/*    and annual_tax_base > 57240.00  and annual_tax_base <= 80136.00 /*  */
/*    and annual_tax_base > 80136.00  and annual_tax_base <= 114480.00 /*  */
/*    and annual_tax_base > 114480.00  and annual_tax_base <= 171720.00 /*  */
/*    and annual_tax_base > 171720.00  and annual_tax_base <= 228960.00 /*  */  
/*   and annual_tax_base > 228960.00  and annual_tax_base <= 343440.00 /*  */
/*    and annual_tax_base > 343440.00  and annual_tax_base <= 457920.00 /*  */
/*    and annual_tax_base > 457920.00  and annual_tax_base <= 686880.00 /*  */
/*    and annual_tax_base > 686880.00  and annual_tax_base <= 915840.00 /*  */
/*    and annual_tax_base > 915840.00  and annual_tax_base <= 1831680.00 /*  */
/*    and annual_tax_base > 1831680.00 and annual_tax_base <= 2747520.00 /*  */
/*    and annual_tax_base > 2747520.00 and annual_tax_base <= 3663360.00 /*  */
/*    and annual_tax_base > 3663360.00 /*  */


/* Tax base bracket */
/*    and alpha.annual_tax_base <= 22847,76    /*  */
/*    and alpha.annual_tax_base > 22847,76 and alpha.annual_tax_base <= 33919,80 /*  */
/*    and alpha.annual_tax_base > 33919,80 and alpha.annual_tax_base <= 45012,60 /*  */
/*    and alpha.annual_tax_base > 45012,60 and alpha.annual_tax_base <= 55976,16 /*  */
/*    and alpha.annual_tax_base > 55976,16 /*  */

/*    and birth_year >= 2000 /* Taxpayer age - completed years as of 2018-12-31 */
/*    and birth_year >= 1988 and birth_year < 2000    /*    */
/*    and birth_year >= 1978 and birth_year < 1988    /*  */
/*    and birth_year >= 1968 and birth_year < 1978    /*  */
/*    and birth_year >= 1958 and birth_year < 1968    /*  */
/*    and birth_year >= 1948 and birth_year < 1958    /*  */
/*    and birth_year >= 1938 and birth_year < 1948    /*  */
/*    and birth_year < 1938                            /*  */

/*    and dependent_exempt_income + dependent_income_from_individuals + dependent_income_from_legal_entities + dependent_exclusively_taxed_income > 0.0
/*    and alpha.spouse_tax_base > 0.00 */
/*    and alpha.spouse_reported_amount >0.00
/*    and alpha.spouse_taxpayer_id != 'NOT REPORTED'
/*    and not exists 
        (from individual_tax_returns as 'Beta'
            where
                Beta.taxpayer_id = individual_tax_returns.spouse_taxpayer_id 
            and Beta.filing_year=individual_tax_returns.filing_year
        )  */

/*    and individual_tax_returns.tax_due <= 0		/* Switch between income tax due > 0 and income tax due <= 0			    */

and exempt_income_items.taxpayer_id != 'DEMO_ID_014'
and exempt_income_items.taxpayer_id != 'DEMO_ID_046'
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
