Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.27
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796694713;
	b=JphiJusbJ3yiLoLOl7HHEjsSSbZBfKxrTfsx9H+S++dC2qRw8yjaoZFQ0yuXfMm2ISP1
	 PdD/IxO4njIN/hOY66WTqOpz1UyXFZXjx9UR+tLVNpwi6PzPZcEvou7FzJGbpGiF3FuVP
	 isYHY2yC1n0F7FM6td3dWelwKCZOC+/BjeW9E1peHLoSihJVJgSwbSounaOkbfS5GEjcS
	 wNai3PEYTgc0GRwdm4+MwmSC6WnFkq9bnWH3vs5junsgLDwCOqKqJ2kiLUIHO9nNo1HLk
	 irWmoHbQVRoyJnS88L7LwqTcL8wbW4IQslIOH9rSS8r0vjERNyvbfl4X2Jc8QoaYiPw==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694713;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 Authentication-Results-Original:x-ms-traffictypediagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:x-checkrecipientrouted:nodisclaimer:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=1PzsYFMsThWugwBEdII0uA//dNxL41iWBb456O9UQZE=;
	b=MhwJ8dB3DN5cGLoQEADJfRyUfoCcYARyaPv3fnR6oN8tiH06ijD3klvodMRux/xqnLTK
	 MM7SZfETn5z4uBx01iyy+rRCQnw8ScQRf6GXUsHw16JNajCkX/sm5zXO3DgDC9HFKNucv
	 CMmgK62QgLF+/jxwgPjR7s0Pig8GkjOaDf3aBlcq8mCXyJe+0JniWhi4ff3mbQo1sxkYm
	 tbHep7w+JwogHCODWaP5cd4UjA9JmeNPZtbZOLkUkmpeKeUbQYBguzjpj9LmObAxEk80q
	 rjb0ZggWNFcUxvhESm61PvRAVinmuy/vVT9c8txko85R47Tki9A01rF8URss3CMcSnQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=flQpftvd;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=flQpftvd;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.27
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011027.outbound.protection.outlook.com [52.101.70.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD318606A32D;
	Tue,  8 Dec 2026 01:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD318606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=flQpftvd;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=flQpftvd
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=t3Tvh7cxZtOChAOhW3RTZyy7XxZS0BSbBCqe0r1fEfzFfxydehZTQX6pDSKB2s/yJMKfkIQkWJ6ebBQ1kQBz4ZNDBG3OwRaqJhf3SzeNfrPFju0mbV+UloqunVNPdRaMFgk98M3PrWP2rkNpi9l16FVhEsSu0b3dNdGSSws1jm1zvi4lkU51wcDqyLQP3ffaLK6Xu+tsfrG8XCLQhNjjKfVt0XV6ahwy2vUTq/Fpe/+ypXo648BG+JSZGfmAB/K7ydcMNLz3hpw3cLSew6gLYOhWmEg/TP2xlsYAaQ350XkvIQl01Xxya6Is5/PQBV7JXWulxZLU1MnQi89cdBNnFw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1PzsYFMsThWugwBEdII0uA//dNxL41iWBb456O9UQZE=;
 b=m2Fg5LA39LOwlAdKJGUoYdCFBs5NQ82TbQUuHwT+ScvjHa7yRVZ0pPVcNbOIEG4aCt5oXpulKsMPcQZqPONtzWYyUwrJBjZkufi40EuOX+BjCQdlTsVhOcxdwU4CGmgjLv/yrkZImVeZDkJPnjNCqaP/hPoN2XtrGdFlhCjPMUV/evtJ2EUYU72t20IdmYV/nFU9e/+i/1iKld1uZRTzpd9dlgJsp9+GQD+MZz5qGYW9XEj07a1H9yyYDE2TxsEiC2A10FJ01ykwCERW99L3t3AlZ0mIq19RxtyHXKE/wNC3nlnN32I54+gY2I4ZdFzUNQBEuZb93Crmecn8XsYltw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=fb.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1PzsYFMsThWugwBEdII0uA//dNxL41iWBb456O9UQZE=;
 b=flQpftvdd6+8PT/oTbS2v5YlTQcArl8293ZAUYci0qama1Q+9Ywk5ObN21IH2Dc5uvjnnQlZEPFg4xAbne9qE9nOebKLWTR3Kze4o1UfLMaCcqrMuf335WJ829++77xH5pnSRf++ksY2QokPXjnAgeFwgpyZ6/+Pwt8WyGxzQ2o=
Received: from DB7PR05CA0097.eurprd05.prod.outlook.com (2603:10a6:10:36::24)
 by AMDPR08MB11481.eurprd08.prod.outlook.com (2603:10a6:20b:719::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 01:51:47 +0000
Received: from DU2PEPF00028D0C.eurprd03.prod.outlook.com
 (2603:10a6:10:36:cafe::a0) by DB7PR05CA0097.outlook.office365.com
 (2603:10a6:10:36::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 01:51:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D0C.mail.protection.outlook.com (10.167.242.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 01:51:46 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IciE4xm5rVgS0hRVpu2Eif04XQJ2tE7mgnxwTdN7oVPTjpHbBoGyLoKnvy8EFmUWH11QgrXOz+Vm/mFhX1vMIpLl4rkbnZuOolBjqQ8qDI+dXr5vL0YstsCus54EnzmszKa+qfRY+8/ij5P3CPzrauxZ1HE78ZUJQxJV0x847uz7hdYovQ9aTnsGjeMjlsKfx6ETwIZRcJfwL+yTrrXTTvE+x3YYefyuxrX9lcG3aOrx3Scrg1LZrATX9qRAUH1iOTW5dcRaSJe4to5fAekhEfpKcTl1oOwr6qPDWHxKI3a2nRgVApzMp1QN6p+zjtQn7vcgoOB3E9eIqS4bre05Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1PzsYFMsThWugwBEdII0uA//dNxL41iWBb456O9UQZE=;
 b=Rv8ee/S4IWPf03dqvbv9XFD5seWtX9SYu9ZtIyXd5bp1xtuxKJ3nbCbHO00UFbpysLDyueNSJuRuFI3jqpHuyhx/yi85lGrPkVZq/BxcXv2L6nbST174UvkYVi7yKcBTPVYF6/1aLs6SakIN4OE4BpmesJmP68ddm1DWXTjBicC/1BNqyHD+fzCsKXcVHFfJWypXs+zKIPOHG57YeG5FeoUfHSfvB+vuUxCUN5UcSCYLaUUBnCgDliBN1v07hJMJYlDCgkv32n8GdW/ugv7SJOgH4GE4O9EJ/B+X/s+fdBKfP2izRveXkHGVIE+QlEeHokPcNziv2nwpPJWOsMyRWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1PzsYFMsThWugwBEdII0uA//dNxL41iWBb456O9UQZE=;
 b=flQpftvdd6+8PT/oTbS2v5YlTQcArl8293ZAUYci0qama1Q+9Ywk5ObN21IH2Dc5uvjnnQlZEPFg4xAbne9qE9nOebKLWTR3Kze4o1UfLMaCcqrMuf335WJ829++77xH5pnSRf++ksY2QokPXjnAgeFwgpyZ6/+Pwt8WyGxzQ2o=
Received: from PAXPR08MB6478.eurprd08.prod.outlook.com (2603:10a6:102:159::16)
 by MMZPR08MB620419.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 8 Dec
 2026 01:51:13 +0000
Received: from PAXPR08MB6478.eurprd08.prod.outlook.com
 ([fe80::c8fa:259b:e024:e40]) by PAXPR08MB6478.eurprd08.prod.outlook.com
 ([fe80::c8fa:259b:e024:e40%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:51:13 +0000
From: Mike Leach <Mike.Leach@arm.com>
To: Amir Ayupov <aaupov@fb.com>, James Clark <james.clark@linaro.org>, Leo Yan
	<Leo.Yan@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, Alexander
 Shishkin <alexander.shishkin@linux.intel.com>
CC: Will Deacon <will@kernel.org>, Mark Rutland <Mark.Rutland@arm.com>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Jonathan Corbet <corbet@lwn.net>,
	Mathieu Poirier <mathieu.poirier@linaro.org>, Randy Dunlap
	<rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, Daniel
 Pereira <danielmaraboo@gmail.com>, "coresight@lists.linaro.org"
	<coresight@lists.linaro.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-perf-users@vger.kernel.org"
	<linux-perf-users@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v6 2/4] coresight: etm4x: Skip features requiring
 unavailable events
Thread-Topic: [PATCH v6 2/4] coresight: etm4x: Skip features requiring
 unavailable events
Thread-Index: AQHdeSEKCDwZNnqGV02MZ6UParM5obdSecJg
Date: Tue, 8 Dec 2026 01:51:13 +0000
Message-ID:
 <PAXPR08MB6478D4A7E2E22B62BC8A56788C562@PAXPR08MB6478.eurprd08.prod.outlook.com>
References: <cover.1795196854.git.aaupov@fb.com>
 <af7838ccf521e6317dbc3ef706dd4b8c979740fa.1795196854.git.aaupov@fb.com>
In-Reply-To:
 <af7838ccf521e6317dbc3ef706dd4b8c979740fa.1795196854.git.aaupov@fb.com>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	PAXPR08MB6478:EE_|MMZPR08MB620419:EE_|DU2PEPF00028D0C:EE_|AMDPR08MB11481:EE_
client-request-id: b766e4c2-0f8a-4b84-aeb5-055b7885bef9
request-id: 47bd4ae0-acb6-4389-2819-08df54cdbd4d
X-MS-Office365-Filtering-Correlation-Id: 5a200df4-e4a3-4a90-6c1b-08df54cdd172
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|1800799024|10070799003|366016|376014|7416014|23010399003|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026121527099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info-Original:
 OZmXohYNkWK+dyz4ef2lsqrJgeFfDV1sqTbNkvO5UK1Ql2cPkT+pjzsWi61Gs/nM6XRmNEh97Bd9HOSLQkabKMH8BY3FL7jpAa1fhK9zm+LBcAcmL1YlS4DOSeKxAHRu/M3TrgWuP9Dr3SCsYQuTjSPiS3Xh0mCXzRWEE/QcPcBrTMJBV6TuLNhdKf63TB/99tzmL28aQQK55JW7VCXYzeguIxfrlI2sNPiMb/1QSMLfoqK74+wc8Di97ll7JkTBqyeTAXZFVcXqYWwsl6glKC7A5OmAfeRslGBE/j7SwhSw1/lvxgNCJCyOVDzxBor4ZDluCgaA+nBEgk+aLIvNlXB2hgE20ANUbEp65TvoEaDZ8uuSwx1GmI7ILf6OhKuDwEfcf8/cpOpRmI+MIYud4Tuqaf61MD98pNpnoi/yiebSKHHtD4IRt/ae8khnWPudxLI9D9AqYhQK7P9jSPGskuKdqjcUpbVkZGyDEEy4Csarb6ASEgGjpAB7bAI9ZCRlpTb7V/fEfnYY1AciFEL8DTobC0uxzZuVN3nM2Ky8/GuEjiXj97EDt6Hsa5ilsqm8kDMIWfifKGAjJsPut06OusBJSUGihwrvFWEVraj2yoQw1WFTTAawFXp7NHxikUL5Jii8cZ81r7YJA3ptQVD0qa8l6pxMAmsnmJjBQfvcXeb4NyizeURi9d7wH4LG1DJXhOAUDk/JdI9aL3FByyDI03D+jL+48fkobsVLwHLNB9E=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(366016)(376014)(7416014)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
 lLKKIhZMevtgMAcMvPqveagnI6GQgz9COm0ugazj6wwWoU4XUU7WDaS49QjaDyVe9tGATh0TMfxe5pdel231t6suRF/Vbx16mrgRZve5rff9UFYsr6UASlNMm+hxiSu2NCOQlVNclYGlkZnZkE9lOgPex0JP2gyLfJC0FJN3id+APdT4s6ohiM55e9/lie1ljdZECAIpetZ074i65FDw2qUrzPt1W9HsNOJa/VzZTMqsmSuI36A/u1E0muvcPYPxwSAkCujY4szkzwCAcsghuZLzd+qBbxaDbi5rtd38w+1+c2KM7nHFNSYpvuF8KN0lywvZp67fyLg+8EosUs28FQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR08MB620419
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 DU2PEPF00028D0C.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	47bd4ae0-acb6-4389-2819-08df54cdbd4d
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|35042699022|7416014|23010399003|14060799003|82310400026|10067099003|261026140227099003|261022105027099003|261026121527099003|261021121427099003|261021123027099003|261009223027099003|261022075727099003|261028144727099003|261102123227099003|56012099006|22082099003|18002099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	xaDJwoVl/HYK7CQ3EA6D2iSvz+LBHeCZjA2Y5F5JHhh+8wd+ksXF4CquqUwUV1eBYyjVhptDE8YahxH7aSa/H0Nwq3i4aED70dQjamTmDYULCyeQxLqu/K7xcrqUEkMGXSrZkvw/D2wJSXCUblwafDf1a+zFOQv8yKGNIdsXUDNhDT7lpPMpX8nmieov43MKCMt138dhG3N/JV9h/5t1Y/2pmN8fqXL85b4MMXWVCPo1+NO2SzqdB2KlFFGSW+zJjlMrCqIPCFR6wLMsaI7oQ8lCJh/wiqNLrbqHPcKF0SSIQVoWFlggmnnD7CK9u21TwCVytD48h+uEMdiPN3WjDSX1uttRv3vbLImO+2NZ3zhCNRXuL53W6uFiQLGmvhzY0yz7aPWaKxwb0qbMevgWq5THSnm57IiOvDia7+xKy6A/9xr1qo/DErc+lEqKxHFJhBSWw3INEXUfvcZIsn8r3cBGc862tOpMwEYNKh79nWSfH3TpdcmFAswKPwkwxZC6pHEPtt5ivslC0y6UU9kBycGc7AsgAxYDJPNj/1yyJH7N786RyklbfKk31SUGrdd2lDQfakMi1S09SRrRS6MVFCF4JvciAd6aPzLwBFUMfyVnpLEzTSesTLb+Gy5Gxy/0lFhECv78JEJ7Cv7z2AmNmHYhw7GtprrBeZTtKsh0gpsV9QGWD/Byw0WozjCu+CKvMW/sUpcf8zq+k7OHLE0zlQ==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(35042699022)(7416014)(23010399003)(14060799003)(82310400026)(10067099003)(261026140227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022075727099003)(261028144727099003)(261102123227099003)(56012099006)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	kn5hrHXHJ7wVBoyKRRExPqg1HJrDK7kJwhXJfkFAnYiWRN4DlQT6Ejc1uupl+VDg/Z55dkhRXVNm/zk4bOrLW7QVR38R+TY3UKEvDhyzjb2tfDdNX++1xXO483n2VcGtwfmkO0YQoU1aTELO7D78uWwpSOdZEuBDqlSQ+Ood4qaFDIXaD3EJ76pNO/hgp7/X5uLFzB6OmJqTMTfsBAE3mx2bRu2DXXAZiMsOD6se+v6Q8hG5oU+e1dZli7LRlhSfMqZjNLiWHqLMEmOHisJ8x5xnoMMyLt9NM7mZtJpodUsADsKMPySodQ0QYDwUW97CExyOaR0WwG7GE5aNUjgV5w3jFtZO3l5yT2KwHqFkmopAXv2qK4DN0Xvl5sjGQPtsOoT6ay9B/icNWJv/up9U+Q6fWTt6UuVYEvG/0MVUawgOc4l7lrC+hQQOfP6csQ5q
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:51:46.7767
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a200df4-e4a3-4a90-6c1b-08df54cdd172
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DU2PEPF00028D0C.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR08MB11481



> -----Original Message-----
> From: Amir Ayupov <aaupov@fb.com>
> Sent: Friday, November 20, 2026 6:55 PM
> To: James Clark <james.clark@linaro.org>; Leo Yan <Leo.Yan@arm.com>;
> Suzuki Poulose <Suzuki.Poulose@arm.com>; Mike Leach
> <Mike.Leach@arm.com>; Alexander Shishkin
> <alexander.shishkin@linux.intel.com>
> Cc: Will Deacon <will@kernel.org>; Mark Rutland <Mark.Rutland@arm.com>;
> Greg Kroah-Hartman <gregkh@linuxfoundation.org>; Jonathan Corbet
> <corbet@lwn.net>; Mathieu Poirier <mathieu.poirier@linaro.org>; Randy
> Dunlap <rdunlap@infradead.org>; Shuah Khan <skhan@linuxfoundation.org>;
> Daniel Pereira <danielmaraboo@gmail.com>; coresight@lists.linaro.org; lin=
ux-
> arm-kernel@lists.infradead.org; linux-perf-users@vger.kernel.org; linux-
> doc@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v6 2/4] coresight: etm4x: Skip features requiring unavail=
able
> events
>=20
> Feature register mappings accept TRCEVENTCTL0R without checking which
> event fields the trace unit implements. A feature that drives EVENT1 can
> therefore load on a trace unit with only EVENT0 and silently produce no
> pulses.
>=20
> Validate the descriptors before checking their requested EVENT fields
> against the decoded event count. Parameterized writes are checked against
> every writable field because parameter values may change after loading.
> Let the configuration manager treat -EOPNOTSUPP as a per-device skip and
> release the unlinked feature instance, while malformed descriptions and
> other errors still abort loading.
>=20
> Suggested-by: Mike Leach <mike.leach@arm.com>
> Assisted-by: Devmate:GPT-6.1-Sol
> Signed-off-by: Amir Ayupov <aaupov@fb.com>
> ---
>  .../hwtracing/coresight/coresight-config.h    |  3 ++
>  .../hwtracing/coresight/coresight-etm4x-cfg.c | 47 +++++++++++++++++--
>  .../hwtracing/coresight/coresight-syscfg.c    |  7 +++
>  3 files changed, 53 insertions(+), 4 deletions(-)
>=20
> diff --git a/drivers/hwtracing/coresight/coresight-config.h
> b/drivers/hwtracing/coresight/coresight-config.h
> index ae6295e3081319..8f3c37b0421e24 100644
> --- a/drivers/hwtracing/coresight/coresight-config.h
> +++ b/drivers/hwtracing/coresight/coresight-config.h
> @@ -245,6 +245,9 @@ struct cscfg_config_csdev {
>   *
>   * @load_feat:	Pass a feature descriptor into the device and create the
>   *		loaded feature instance (struct cscfg_feature_csdev).
> + *		Return -EOPNOTSUPP if the device lacks required resources;
> the
> + *		manager skips that device. Other errors abort loading. An
> + *		unsupported feature must leave device state unchanged.
>   */
>  struct cscfg_csdev_feat_ops {
>  	int (*load_feat)(struct coresight_device *csdev,
> diff --git a/drivers/hwtracing/coresight/coresight-etm4x-cfg.c
> b/drivers/hwtracing/coresight/coresight-etm4x-cfg.c
> index 52cb036bb04b96..278329075f380d 100644
> --- a/drivers/hwtracing/coresight/coresight-etm4x-cfg.c
> +++ b/drivers/hwtracing/coresight/coresight-etm4x-cfg.c
> @@ -127,6 +127,28 @@ static int etm4_cfg_map_reg_offset(struct
> etmv4_drvdata *drvdata,
>  	return err;
>  }
>=20
> +static int etm4_cfg_check_eventctl0_support(const struct cscfg_regval_de=
sc
> *reg_desc,
> +					    unsigned int nr_event)
> +{
> +	u32 requested;
> +
> +	if (reg_desc->offset !=3D TRCEVENTCTL0R)
> +		return 0;
> +
> +	/* Parameters can change after loading, so check all writable fields. *=
/
> +	if (reg_desc->type & CS_CFG_REG_TYPE_VAL_PARAM)
> +		requested =3D reg_desc->type & CS_CFG_REG_TYPE_VAL_MASK
> ?
> +			    reg_desc->mask32 : U32_MAX;
> +	else
> +		requested =3D reg_desc->type & CS_CFG_REG_TYPE_VAL_MASK
> ?
> +			    reg_desc->val32 & reg_desc->mask32 : reg_desc-
> >val32;
> +
> +	/* Four events use the full register: do not shift a u32 by 32. */
> +	if (nr_event < 4 && (requested >> (8 * nr_event)))
> +		return -EOPNOTSUPP;
> +	return 0;
> +}
> +
>  /**
>   * etm4_cfg_load_feature - load a feature into a device instance.
>   *
> @@ -149,6 +171,7 @@ static int etm4_cfg_load_feature(struct
> coresight_device *csdev,
>  	struct device *dev =3D csdev->dev.parent;
>  	struct etmv4_drvdata *drvdata =3D dev_get_drvdata(dev);
>  	const struct cscfg_feature_desc *feat_desc =3D feat_csdev->feat_desc;
> +	const struct cscfg_regval_desc *reg_desc;
>  	u32 offset;
>  	int i =3D 0, err =3D 0;
>=20
> @@ -162,12 +185,28 @@ static int etm4_cfg_load_feature(struct
> coresight_device *csdev,
>  	 */
>  	feat_csdev->drv_spinlock =3D NULL;
>=20
> -	/* process the register descriptions */
> -	for (i =3D 0; i < feat_csdev->nr_regs && !err; i++) {
> -		offset =3D feat_desc->regs_desc[i].offset;
> +	/* Validate every description before deciding whether to skip a device.
> */
> +	for (i =3D 0; i < feat_csdev->nr_regs; i++) {
> +		reg_desc =3D &feat_desc->regs_desc[i];
> +		offset =3D reg_desc->offset;
> +		if ((reg_desc->type & CS_CFG_REG_TYPE_VAL_PARAM) &&
> +		    reg_desc->param_idx >=3D (u32)feat_csdev->nr_params)
> +			return -EINVAL;
> +		if (offset =3D=3D TRCEVENTCTL0R &&
> +		    (reg_desc->type & CS_CFG_REG_TYPE_VAL_64BIT))
> +			return -EINVAL;
>  		err =3D etm4_cfg_map_reg_offset(drvdata, &feat_csdev-
> >regs_csdev[i], offset);
> +		if (err)
> +			return err;
>  	}
> -	return err;
> +
> +	for (i =3D 0; i < feat_csdev->nr_regs; i++) {
> +		err =3D etm4_cfg_check_eventctl0_support(&feat_desc-
> >regs_desc[i],
> +						       drvdata->caps.nr_event);
> +		if (err)
> +			return err;
> +	}
> +	return 0;
>  }
>=20
>  /* match information when loading configurations */
> diff --git a/drivers/hwtracing/coresight/coresight-syscfg.c
> b/drivers/hwtracing/coresight/coresight-syscfg.c
> index 2bfdd7b45e49c8..11946e5718fc5e 100644
> --- a/drivers/hwtracing/coresight/coresight-syscfg.c
> +++ b/drivers/hwtracing/coresight/coresight-syscfg.c
> @@ -176,6 +176,7 @@ static int cscfg_load_feat_csdev(struct
> coresight_device *csdev,
>  				 struct cscfg_feature_desc *feat_desc,
>  				 struct cscfg_csdev_feat_ops *ops)
>  {
> +	struct device *dev =3D csdev->dev.parent;
>  	struct cscfg_feature_csdev *feat_csdev;
>  	unsigned long flags;
>  	int err;
> @@ -189,6 +190,12 @@ static int cscfg_load_feat_csdev(struct
> coresight_device *csdev,
>=20
>  	/* load the feature into the device */
>  	err =3D ops->load_feat(csdev, feat_csdev);
> +	if (err =3D=3D -EOPNOTSUPP) {
> +		devm_kfree(dev, feat_csdev->regs_csdev);
> +		devm_kfree(dev, feat_csdev->params_csdev);
> +		devm_kfree(dev, feat_csdev);
> +		return 0;
> +	}
>  	if (err)
>  		return err;
>=20
> --
> 2.52.1

Reviewed-by: Mike Leach <mike.leach@arm.com>
