#import "../../../preamble.typ": *
#import "@preview/combo:0.1.0"
#show: conf

#let Title = "CH 10 - Trade, Exchange, and Capital Flows"
#set-title(Title)
#meta(title: Title, author: "Luke Lu")

#defn[*Current Account*

- Trade balance(exports goals + services - imports of goods and services)

- Net primary income(dividends + interest payments)

- Net secondary income(foreign aid + remittances)]

Canada is a *small open economy*
- Price takers(cannot influence prices of goods and services in global market and interest rates in global financial markets) 

- Open and free economy, very much effected by the global economy


#defn[*The Balance of Payments* \

The *balance of payments* is a comprehensive record of all transactions between residents and non-residents over a period.

$ "BP" = "CA"+"KA" +"FA"+"statistical discrepencies" = 0 $
$ "CA" approx -"FA" $

- The current account(CA) records trade, income, and transfers
  $ "CA" = ("Exports" - "Imports")+"income" - "transfers" $
  
  - Canada usually runs a CA deficit
- The capital account(KA) records capital transfers and the acquisition/disposal of non-produced, non-financial assets(very small, set to 0)

- The financial account(FA) records net financial between country and the rest of the world: Direct Investment + Portfolio Investments + Other Investments(set to 0)+ Official Reserve Assets(set to 0)
]

Examples:

Canada buys \$100 worth of machine from Germany and borrows \$100 from Germany to pay for machine

#table(
    columns: 2,
    align: auto,
    stroke: 0.5pt,
    inset: 6pt,
    [CA], [FA],
    [-100], [+100]
    )

Canada sells \$100 machine to US and receives \$100 payments



#defn[*Nominal Exchange rate* \ 

The *nominal exchange rate* is the price of a country's currency in terms of another country's currency, that is the relative price of the currency of two countries.

$ E = "US dollars per Country Dollar" $

]

$E = 0.7$, for 1 CAD, can get 0.7 USD. For 1 USD, we get $1/0.7 = 1.43$ CAD.

Increase in CAD causes to $E$ appreciate, then exports cost more and imports cost less.

CAD correlates quite strong with commodity prices, especially oil prices.

#defn[*Floating Exchange Rate* \ 

Market forces determine the exchange rate. The central bank does not defend a particular level.(Most countries: CAD, EUR, JPY, CHN, etc)
]

#defn[*Fixed Exchange Rate* \ 
The central bank fixes the value of the domestic currency relative to another currency or a basket of currencies and intervenes to maintain that value. (HKD is example)
]

To defend a fixed exchange rate, the central bank buys/sells its domestic currency and sells/buys foreign reserves to balance it out.

The effects could be depleting foreign reserves or creating inflation.

#defn[*Managed float* \ 

The maket forces determine the exchange rate, but then central bank intervenes periodically to influence its value or limit excessive fluctuation.]

The Impossible Trinity
#align(center)[#image("../../../pictures/yr2/econ2_ch10_1.png", width:10cm)]

#defn[*Real Exchange Rate* \

$epsilon$ is the relative price of the same basket of good in two countries using the same currency. It also takes into account the inflation rate in both countries
$ epsilon = (E P)/P^* $

Where:

- $E$ is the nominal exchange rate
- $P$ is the domestic price level
- $P^*$ is the foreign price level

]

Then $epsilon arrow.t$, export $arrow.b$, import $arrow.t$

Example: Initially, the real exchange rate is 1:1

Case A, CAD depreciate 20%, the Canadian basket costs 80 compared 100 for US. The real exchange rate depreciates 20%, Canadian competitive

Case B, CA inflation by 25%, Canadian basket costs more, less competitive
#table(
    columns: 4,
    align: auto,
    stroke: 0.5pt,
    inset: 6pt,
    [], [Initially], [Case A], [Case B],
    [$E$], [1], [0.8], [1],
    [$P$], [100], [100], [125],
    [$P^*$], [100], [100], [100],
    [$epsilon$], [1], [0.8], [1.25]
    )

*Terms of trade* $ = "Price of exports"/"Price of imports"$

When $E arrow.b$ in short run, $epsilon arrow.b X arrow.t M arrow.b N X arrow.t$ in long run

*Exchange rate pass through* measures how much a currency movement affects the domestic prices

#defn[*Tariff* \ 
*Tariff* is a tax on imports

- Ad valorem tariff(percent of the value of the good)
- Fixed tariff(a fixed amount)

A tariff is paid by the importer.

It is more of a political pressure rather than economic tool. It almost never benefit the economy of the imposer of the tariff.
]

Example: US importer purchases 25% for 2000USD, then the tariff will be $0.25* 2000 = 500$USD

*Deadweight losses* are the resulting inefficiency costs by taxes(tariffs)

#align(center)[#image("../../../pictures/yr2/econ2_ch10_2.png", width:12cm)]

== Capital Flow

In general
$ N X = Y- (C +I +G) $

When the domestic spending exceeds output, net exports are negative.

When output exceeds domestic spending, net exports are positive

The current account also includes net income and transfers from abroad.

If we ignore net primary income and net transfers from abroad, then $"Current Account" approx N X$

\
Add taxes on both sides

$(Y-T-C) + (T-G) - I = N X ==> "Private Saving" - "Public Saving" - I= "Net Export"$

In a simplied economy: $S$ is total saving

*Important*:
$S = Y -C - G ==> S-I = N X approx "Current Account" = - "Finanicial Account"$

*Twin deficit*: most countries runs Current Account deficit and Budget deficit

== External Wealth

#defn[*Net International Investment Position* \ 
$ "NIIP" = "external financial assets" - "external financial liabilities" $

Exchange rates and asset prices also change the NIIP.
]

*Sources of External Financial Vulnerability*:

1. Short-term external debt increases the risk of a crisis because the country must refinance its debt frequently

2. Debt denominated in foreign currencies increases vulnerability because the country cannot create foregin currency to repay its debt

3. Low foreign exchange reserves limit the country's ability to meet its foreign currency obligation.

#defn[*Suddent Stop* \ 

A *sudden stop* is an abrupt decline or reversal in external capital inflows.

- Foreign lenders may refuse to renew loans or buy securities.

- Capital flight occurs when investors move funds abroad, oftern fearing default or depreciation.

- A balance of payment crisis arise when external payments cannot be financed on sustainable terms

]

A sudden stop cause a forced adjustment on the financial structure or the government

#defn[*Currency Mismatch* \ 

A currency mismatch occurs when liabilities in a foreign currency are not matched by assets or income in that currency. 
]

Circle of death of small open economy:
#align(center)[#image("../../../pictures/yr2/econ2_ch10_3.png", width:10cm)]
