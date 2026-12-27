# Tax data analysis — historical SQL samples

**Author:** Luis Felipe de Aguilar Paulinyi  
**Original work:** 2019, Center for Tax and Customs Studies (CETAD), Brazilian Federal Revenue Service  
**Purpose:** Technical portfolio and research fellowship applications

These scripts document a historical workflow for preparing aggregate statistics on individual
income tax returns, including the migration of reporting logic to SQL.
The collection contains 48 distinct scripts, grouped by the original table numbers.
They illustrate joins, conditional filters, grouped aggregation, financial summaries,
income and tax-base brackets, and demographic breakdowns.

## Published research output

**[Read the original official report (PDF)](docs/grandes_numeros_irpf_2018_2019.pdf)**  
*Grandes Números IRPF — Ano-Calendário 2018, Exercício 2019* (Brazilian Individual
Income Tax Statistics, calendar year 2018, filing year 2019).

The attached 36-page Portuguese-language report was published in June 2020 by
the Brazilian Federal Revenue Service (Receita Federal), through its Center for
Tax and Customs Studies (CETAD). It provides the published aggregate statistical
output of the historical reporting work represented by these SQL samples.

### My contribution

I personally developed all the SQL queries, carried out the statistical analysis,
generated the tables, and wrote, compiled, and edited the report in its entirety.
The work was technically peer-reviewed by **Irailson Calado Santana** and
**Roberto Name Ribeiro**.

The report was published by Receita Federal and CETAD under institutional
credits. **PDF page 2** lists me, Luis Felipe de Aguilar Paulinyi, as a member of
the technical team. The description above specifies my individual contribution
to that institutionally credited publication.

The report includes a methodological annex (PDF page 5) describing the
selection of active returns, filters for inconsistent values, and income-group
definitions. It presents aggregate statistics on tax returns, income, deductions,
tax liabilities, assets, debts, gifts and inheritances, with breakdowns by income,
demographics, geography, and occupation. The SQL samples retain the historical
table numbering so that reviewers can compare the code with the corresponding
published tables. Table 1 (PDF page 6) reports **30,269,014 tax filers**, illustrating
the scale of the underlying administrative-data workflow.

**Source:** Receita Federal do Brasil, Centro de Estudos Tributários e Aduaneiros
(CETAD), *Grandes Números IRPF — Ano-Calendário 2018, Exercício 2019*, June 2020.
[Official publication page](https://www.gov.br/receitafederal/pt-br/centrais-de-conteudo/publicacoes/estudos/imposto-de-renda/estudos-por-ano/grandes-numeros-do-IRPF-2008-a-2025/gn-irpf-2019-2018.pdf/view).
The publication expressly permits reproduction with attribution to the source.
The supplied PDF is included unchanged; the official publication page identifies
a correction to Table 7.

## Repository contents

| Table | Statistical topic |
| --- | --- |
| 01 | Tax returns by form type |
| 02 | Tax liability status |
| 03 | Sex and return form type |
| 04 | Sex and age group |
| 05 | Annual tax base bracket |
| 06 | Annual tax base bracket and sex |
| 07 | Gross taxable income bracket |
| 08 | Taxable income and income subject to exclusive taxation |
| 09 | Total income bracket |
| 10 | Dividend and microenterprise income by total income |
| 11 | Dividend and microenterprise income recipients by main occupation |
| 12 | State |
| 12A | State-capital municipality of residence |
| 13 | Occupation category |
| 14 | Main occupation |
| 15 | Gifts and inheritances by amount bracket |
| 18 | Income tax calculation (including additional deductions) |
| 19 | Taxable income components |
| 20 | Exclusively taxed income by type |
| 21 | Exempt income by type |
| 22 | Assets by type |
| 23 | Debts and encumbrances by type |
| 24 | Payments and donations by type |

Files with `_gifts_and_inheritances` in their names contain the corresponding variants for gifts
and inheritances; files with `_single_run` in their names contain the historical combined
or repeated-query versions. See the [SQL directory](sql/) for all scripts.
SQL scripts for Tables 16 and 17 and the separate Tables 12B and 12C were not supplied.
Tables 16 and 17 are available as published aggregate results in the attached report.

## Data protection and editorial changes

- The original taxpayer identifiers have been replaced with fictional, nonnumeric
  `DEMO_ID_###` tokens. A token has the same meaning within this review collection.
  No mapping to the original identifiers is included.
- Database, table and field names have been replaced by descriptive fictional English names.
- The original Portuguese comments and output labels have been translated into English.
  A missing-information string used in a filter has also been translated.
- Original query logic, numerical parameters, the 2019 filing year, filters, joins,
  aggregations, and historical commented-out alternatives have been retained.
  No duplicate copies of byte-identical source scripts are included.
- These are illustrative source-code samples, not an operational system or a data release.
  No taxpayer-level data, query-result extracts from internal systems, credentials or
  connection settings are provided. The report contains published aggregate statistics only.

The original programming work predates generative AI. AI-assisted editing was used
in preparing this portfolio copy to translate the text, substitute identifiers and
organize the files; it was not used to create the original analytical queries.

## Reading and execution

The examples refer to fictional schema and column names and retain the syntax of
the original database environment, including optional commented-out filters and
legacy comment delimiters. They are intended for code review, not for execution against
institutional databases. No live database or row-level tax data is included, and this
review copy has not been executed against the original database. The supplied code
  is a historical sample, not a complete reproducible pipeline for the published report. Some historical drafts
may contain incomplete syntax or experimental filter combinations; these are preserved
rather than silently corrected.

The report is a publicly available, attributed institutional publication. Permission
to reproduce the report does not establish permission to distribute the historical
SQL code; the author should confirm applicable institutional authorization before
public distribution of the code samples.
