-- Insert the comparison at the existing section heading without rewriting the article.
WITH section AS (
  SELECT
    '<h2>Business storage or an operational warehouse?</h2>' AS heading,
    $comparison$
<div style="overflow-x:auto" role="region" aria-label="Storage and warehouse comparison" tabindex="0">
<table style="width:100%;min-width:38rem;text-align:left;border-spacing:0.75rem;vertical-align:top">
<caption>Compare self-storage, micro-warehousing and warehouse leases at Midpoint</caption>
<thead>
<tr><th scope="col">What to compare</th><th scope="col"><a href="/vacancies/stor24-self-storage-at-midpoint-midrand">STOR24 self-storage</a></th><th scope="col"><a href="/vacancies/stor24-micro-warehousing-at-midpoint-midrand">STOR24 micro-warehousing</a></th><th scope="col"><a href="/warehouses#compare-spaces">Warehouse lease</a></th></tr>
</thead>
<tbody style="vertical-align:top">
<tr><th scope="row">Best fit</th><td>Boxes, furniture or small volumes of stock where the facility permits business goods.</td><td>Business stock, tools and equipment with regular access.</td><td>Daily receiving, picking and dispatch with staff on site.</td></tr>
<tr><th scope="row">Trade-off</th><td>A small footprint can be enough for occasional access. Confirm delivery and access rules.</td><td>Business storage offers more room. Confirm whether you may pack orders, receive deliveries or work inside.</td><td>Choose the building for its loading, yard and power. Budget for the full lease and any works your operation needs.</td></tr>
<tr><th scope="row">How to compare price</th><td>Request the full monthly quote for the unit size you need.</td><td>Request a monthly quote for the specific unit and check which charges are included.</td><td>Compare published asking rates and indicative base rent, then confirm VAT, recoveries, utilities and parking with leasing.</td></tr>
</tbody>
</table>
</div>
<p><strong>Comparing 9 m&sup2; storage in Midrand?</strong> Ask for a written quote for a unit of that size and confirm its availability, dimensions, access hours, deposit and any insurance, lock or administration charges. Compare the all-in monthly cost and one-off charges for the same rental period.</p>
$comparison$ AS html
)
UPDATE "BlogPost"
SET "contentHtml" = replace("contentHtml", section.heading, section.heading || section.html),
    "updatedAt" = CURRENT_TIMESTAMP
FROM section
WHERE "id" = 'cmtjogmpi02bnti01gbgwze6m'
  AND "slug" = 'commercial-storage-vs-warehouse-space-in-midrand-which-do-you-actually-need'
  AND "status" = 'PUBLISHED'
  AND length("contentHtml") - length(replace("contentHtml", section.heading, '')) = length(section.heading)
  AND strpos("contentHtml", 'aria-label="Storage and warehouse comparison"') = 0;
