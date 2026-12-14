Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797268213;
	b=yigI05AK9tdx2uiG7Izw2itInii/IJwD0xDgTQlzJ9A2GMhtZ0i+z+cvhn7YyR57rmgg
	 kSIaTs6ioWKVZg7q7xiUCN7+p3zI1k67YE33iteP+/zNQ6jL26QK5qzBTVhYDhgKCJZ8s
	 ++4UJIpEA3uZNaG02FLIRV/9mMz6trnOQAt60Syh9fQ/CK9raGSEcLsT9ir9RZc6zy50l
	 5iBf784UkxbC+njs1uTcqcH2JYxcgBYPOX7hcop8ccfaepsWgF0vElS77XdP6b+a/lL3d
	 ilaYYx7Rg4Xi18OBBa8Psfr3DxfVnS7o+NfHj5JfN9kX4RwaDhYNm6hcVP1lZ6R+t8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268213;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=DYhd/LyueRthOxRKm/hmvpxdfe47qjQj0OX+3M8bAN4=;
	b=XuiDRKC/vimHGT23dUtngZC8+EIQO0fWlWUQR79teFVBvhCZrNxv5VTC9pqINvpT3gjP
	 +Xdvj01c4bBDuG9ZYWtKnSFd1Om/N6yaxcX4qbr+tARQE/2X8KekzTUY+PL+G9ItueAkS
	 IfQuGEAEpWUsDhcJ2HbVwoQ8TiGG/JVZA0pz42Xz62/Gd9oVBgbZ22lDwbHAHMLlFF1rd
	 9IsCBswilVaBLC/2ZdpBb25SzG3GBeKjS0Sa18EL+fb5EXHFA5e8aLUbmx7gsIxB/P5Bd
	 +GVtQ63ubJsVpYVJqDJHm2mCj1KGU4Af8ND35n4Dc37rAX/zPn0hb1icnxqc9Qs+uPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XAQz9b4X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.44
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013044.outbound.protection.outlook.com [40.93.196.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8C0606A31D;
	Mon, 14 Dec 2026 17:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XAQz9b4X
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GQ4KHoklP9iN4vlVs6Qk0LxIu4IO/c+TIqdItWXqi/dVAuY1oBMfp6sliHIpvO33djUxOnT3QfYyv094zP8GS0T9X28BzNJZYgYgzEvXnYKotu9VljLdKW7Z8j+AnlptNMlIGmZWNDlqcuJXq2OYOsbG2bhnnswxaO6QG/2uE26G8iyt35m5I/1M768OptseH3E8NY5vuzfDqkqLD4f+RxurtF5Jfgm0YGlIWNFiR5CSMpqDJLuaHyD4uaJ+/tL8vKqmgiO3PWvX2pKalh8rrEDchAcrSJrmjhNoSDjYJf4WqfvsKCktVN0Ay/YqUhGO/f14TTCeGGh2enCUPi/EIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DYhd/LyueRthOxRKm/hmvpxdfe47qjQj0OX+3M8bAN4=;
 b=vmG6L99n7FShb4M6wiMG5Ak75dGP2xu56VA++cA+xqZY7L1SDG7gdVkRKZK9DzmdFsc5KGYNLIfAl+fRdW44ecgNn2NfX4IBGuoq8jqPnnkjeWN8vqCO2SPU6YLxKdCakZQCiFdpKZVlxLqzZm1cjH5w+jx6Csa1ox0Tn4GPcvxVO0AAxbMoG0EiFMKDK6Byf0v/nilLpTS9CRTpuJM5hsMU7BxC5ulpd1nCBLofUrkD22Vs0E276v6+mnZ7Xp40ii/U4DwiCEZ1hMAfxf97QqlDdXqlNhp0tBgtHkun49CnqEeGXvAnI9SBy4Pdm/99blekTblZGStIUEGA++dyPQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DYhd/LyueRthOxRKm/hmvpxdfe47qjQj0OX+3M8bAN4=;
 b=XAQz9b4XzQf+HuxrbVEm+tv55UBdoZmmbid+afiC3CWqWh9L8b14IAE2WH8+7KGiSki0++UELHoMnOlevfMbmlKpe80ggh5MLBY77nZXfZ0RW2d+9oJSKUJAp0UI2aNrmOvYqr2s1mIr0lGmX3NpYma18t9aMYMpAPwDXMN2QOioD5vbLm9VNM/0SPSMOipzS4Jie6WY6kSaSFu2T0unqUXY9WjlFUvfibrDvfBvfO2+maN6gHdnrCftS9LEsZ1KWwo9kyy8TwiPEhC2thpID4E4OmvH2S7IkeIYk/hhwmthM/QC6OIpaAAbhnoSgt4oC1rmAdM31Sd4j69GNhPqtQ==
Received: from MW4PR12MB6777.namprd12.prod.outlook.com (2603:10b6:303:1e9::17)
 by DS6PR12MB519164.namprd12.prod.outlook.com (2603:10b6:8:52b::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Mon, 14 Dec
 2026 17:10:08 +0000
Received: from MW4PR12MB6777.namprd12.prod.outlook.com
 ([fe80::2833:3b27:7d07:763c]) by MW4PR12MB6777.namprd12.prod.outlook.com
 ([fe80::2833:3b27:7d07:763c%4]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 17:10:08 +0000
From: Besar Wicaksono <bwicaksono@nvidia.com>
To: Chun-Tse Shao <ctshao@google.com>
CC: Stephane Eranian <eranian@google.com>, Mark Rutland
	<mark.rutland@arm.com>, Alexander Shishkin
	<alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, Adrian
 Hunter <adrian.hunter@intel.com>, John Garry <john.garry@linux.dev>, Will
 Deacon <will@kernel.org>, James Clark <james.clark@linaro.org>, Mike Leach
	<mike.leach@arm.com>, Leo Yan <leo.yan@linux.dev>,
	"linux-perf-users@vger.kernel.org" <linux-perf-users@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, Peter Zijlstra <peterz@infradead.org>, Ingo
 Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>, Ian Rogers <irogers@google.com>, Matt
 Ochs <mochs@nvidia.com>
Subject: RE: [PATCH] perf vendor events arm64: Add Tegra410 UCF SLC read
 hit/miss metrics
Thread-Topic: [PATCH] perf vendor events arm64: Add Tegra410 UCF SLC read
 hit/miss metrics
Thread-Index: AQHdhquiprZnx2bJSEymsYRqAfzttLdcv/kA
Date: Mon, 14 Dec 2026 17:10:08 +0000
Message-ID:
 <MW4PR12MB6777AD04945DDCFFD7B6530FA0502@MW4PR12MB6777.namprd12.prod.outlook.com>
References: <20261208003233.2129953-1-ctshao@google.com>
In-Reply-To: <20261208003233.2129953-1-ctshao@google.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR12MB6777:EE_|DS6PR12MB519164:EE_
x-ms-office365-filtering-correlation-id: 5aa6fe9d-a9ef-4610-fcf7-08df5a051b04
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|18002099003|22082099003|38070700021|10067099003|261021121427099003|261022075727099003|261026121527099003|261009223027099003|261102123227099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 FC4lQOIEK97SLItORS7obSp4C4o7sC7xnZyrwkkitc/p1k8FahhMAdBbDJcrk3TmWd93ssmCCSPTmlgVT2rwX7rHxAY36HUm8WtJn7FvQqqnxb/SxoiLWRsJvRMg3N6/QPH2QCOd6oeAhK8zq04C8a2Ip7h2zPoJqOGyJmN72l/t6G/og13bqvuBWIHgLcyXE/6Ekuune2wdMb2RzsOAGkowuAwa796v5chSfMArr/mn9Q1bdBJnCBUgC8LpxH0cISXppH6mnYUrbcALTMY/x111ZCZWX1MCvAQo+0olK4Be73sAQKmRepd2QmRTCMOrS+m0h+rjSJWf/hgaEIz4bGIBZkZjRXYROEwo/D+1xa0NM2QQWCJpqHn8HuhAn72CS0XxsJ2oW5qdrvymge/InonFezaP+vr9f6sAWkD8HGWMX8OiZls7R5aZw1cRD+K1TiTWCKwZ5vqpS8k8QBegX/HDZp16THamPNUlvyj+BCXUThDhbavhh/HrHsIyURl50bUw+b6iTv+Xs/rijJidRLwf1eLuSby+gJfSO9WOWDPr89qcDZA7CYlks8WjM3Q+sImHspDwgyaDIctmymWzgmcr6atGsMKDWnIlnnVakoAK/6hV8uDr6E5/xwSZdUW9wPt00LeggXKYt23ZGugA+ZX8UBv0eJCxeJm/svcepzzwgly1/u85Fn7wYhJ5QEa39mTt+qJl2pJqXt0Gug3WLZAYige24MlBTr0Vph+XPes=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6777.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(18002099003)(22082099003)(38070700021)(10067099003)(261021121427099003)(261022075727099003)(261026121527099003)(261009223027099003)(261102123227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?c3Ruek96T211bUIzL2hpT043Q3l2citrMVNCSEhHSFE5eHVENnNpekZWVmU3?=
 =?utf-8?B?NEQ1SnV2dWNvcjIwSTNBUi91cEo5QXBEdkpMVnNCWExScVVuOW9xb0phUG1z?=
 =?utf-8?B?cFhlMDM4OXRQZGJ4N3djdVVVTTJVOHBsbzdKSzRNZFJQbzVMSU9wR25TTjlr?=
 =?utf-8?B?dlorbnBzZHpoMlZ0WXR2V0dGeGF6OTRjUnk3S20xSldDZUNVaEhnanJOVEc3?=
 =?utf-8?B?Mkh4V2NKMWFWUGwwNCtXV0lkUStkSGVtM3NGR0ZSUFRYWU1RdFI1VUpjMXFC?=
 =?utf-8?B?T1AxVm5YY0YrMW00eWlZdzhNSS96SWkwd3VXbkVCbThIV2pmaEJ1QzlVRHpO?=
 =?utf-8?B?QW1MZmxOUXN1WnpVUnFSM29WQW9aNnMzMUUwc0dsWGxrcFJVZDZCREQ4S0Zy?=
 =?utf-8?B?SS9BTVh2TVlUYzl5ZWI0WCtxajg3b1Q0VHBpejN6cG9JT2JtQitqOE5oMmg0?=
 =?utf-8?B?elFNT2J5Y2J3b2hVaXdxYXl2Y245UzFraDRKYzluZDQyUGR6dGp2TzVhdUZp?=
 =?utf-8?B?T0ViTG9SVmw1NnViRDFNYnhxMGVZMFpiQkUwTEErSGJyRFlZSlcxU2dwcDV1?=
 =?utf-8?B?VmJ6V2xFMUI5TmpZaUFpRnZDQkE2ekFtRlFIeDdiTnJoeFU3eUd4Yi9nTHV0?=
 =?utf-8?B?TVZRdzZrbTgyZXNYQ21MTVY0NjByZm5GRzU4bmdwQk1MQTdvK0FGUTQzTUFK?=
 =?utf-8?B?Nzg5T2haU0pMMFBhN2x0bHlGRGhoWlBjWXYydDI2KzdjNTNCY0lKT2czYU5Y?=
 =?utf-8?B?YVdjUjNaaW1ncEdRQXRNck92SC9wYTg1NWhwelZ5eGUyS0NVQ3VGT3NKNjhZ?=
 =?utf-8?B?RmJjdmJvdE1FbjJqemovOVAvdkE5R0dmZjVFbGk1Mit6R2FleDZmaENpcito?=
 =?utf-8?B?Y3F6QzVNNCtYWVQ2QlBGMzB0aU5zbFM3dXZYa21BVkcrUzk0TnQ5cnZFL0Zn?=
 =?utf-8?B?SDMzYXJsdmRPNUd4K296aVVWK0Z3d05WZDhmOE9yVVYwLzRVU2ptdWpodGd0?=
 =?utf-8?B?dytuWUo2OTRYZHpwa0x6ZEdjUTQxNTdTVVl0dmpFa2l0VXcweGJOUHhUdWp5?=
 =?utf-8?B?QmROMzJ5Z1NIaHVtcXNEbG0zT1J4QVBnd0szcWh5eEFuU3hsb3FqbHh6Qmgy?=
 =?utf-8?B?SjhGYXUwWVVaNjZHalB1NEl6YmJEcFZuNlNYOFk3MXlaODFlVzYwa3pUUmQ4?=
 =?utf-8?B?WDJZQmFyZmVyNWdYcVpWcVFSUHMwbHRNdWUyS1paQUkrSGR1NEtqNXBOSDlt?=
 =?utf-8?B?NlJFV01qb1Q1Vzk5RnFORE1BZisvdVhnSVNvVHZwU1d6TVgwVFpTRmsrbDBq?=
 =?utf-8?B?OC9NNWxubzZjNUJvRGgrRzM3T20wNUp3SEdSbFFnNzR2b2JxWUpDM0M0dnF6?=
 =?utf-8?B?UWlxTUwwRFk1Y01rd2NlSU9sSGVsYlZ4SXBpQkhGY0dwdnZJV1BOeDNPdC96?=
 =?utf-8?B?SGI5WmFNTHAxdFZ4NnJLYmJCQjFJTFg1N0JkeW95ejBVclpRZzFjd2FBSUhr?=
 =?utf-8?B?WFgxWWFPMkI5OU5LcE1ULzlNYnV6cFdKZWU4NVJueUQ0a2FrMUpheEZQQi9k?=
 =?utf-8?B?Q0ZMOTZFWXV4VWdBcGlIYzRTd1BEUUVaMStKRS9vYW00SG1PamVnLzc0Ky84?=
 =?utf-8?B?aWhzZllaOTBoWFB3NGlEeUJzWnpsVEpSeHJURXllTVZveE4rVUtNR1lCRzVY?=
 =?utf-8?B?TERLUHlBZHUzMzg2M3NnVERtaUc1UjNLSytuZ0xXZFlOSUV0MmpnWWhaNXQ1?=
 =?utf-8?B?KytrYkh5ZlpNZGxEZ3dOL29rMzZJK0NoZEJNbWtOckdIL0RtNUh1VWxYU1Ji?=
 =?utf-8?B?L1dLcnluMVZBcElhT2hwQmc3cVd4VXFDeXZSOEpUeklkQlNSRExiS3drQU1l?=
 =?utf-8?B?KzJ0eHZlbWwvOUxFWVFYZnNKNlVGKzNPZGNWUEV4elUwd3drcnZnUmRwWUVK?=
 =?utf-8?B?c2IrVW0wVUE0cVJyc09yaUlJa2hqVG5kMnNpZTJDS2FzdWt5UFdXWUVSc3I5?=
 =?utf-8?B?QUhJY0UwUDFUYU9BUll5UXFvRDcxNWR5Mk4weTd1WGNXbGRudGpzV3BLV0Ru?=
 =?utf-8?B?OGM1MGpaeG9VVzJZUlpSVWk2TjJoU2JKWTlqRm1ycDY4KzRhL1FrMlRWV3dK?=
 =?utf-8?B?RmdhdkhOR0Y1dFF1RFBOcTUrR1o2SEI1NWlDVVhIRDIwTUVEbW9VWWZQckVP?=
 =?utf-8?B?ME4vYWFRd1NoTVEzNHJIR1pwL3c5L3Y5anduanRmS0FiWmJlVThJVUdyQkxj?=
 =?utf-8?B?Y04vcEEwUEt2bFpZQ29oOEJ0UjMwRFF6ZGFqVjBuQVpBMW1WU01RUWhvQjNl?=
 =?utf-8?B?aURsWStJTjBvNTNLVEltYUFYMTN4N09IQlluWWR2STRhdXFrZUZZUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6777.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5aa6fe9d-a9ef-4610-fcf7-08df5a051b04
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 17:10:08.4252
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ihYxHQ0LppFuhn+UIUmSq1v5nrA6sDZicf6hbvh79jqp/Ab19rJpbKH8j3jYf/iDV/a77NzUWdtjtP4KpK0/vQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB519164

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogQ2h1bi1Uc2UgU2hhbyA8
Y3RzaGFvQGdvb2dsZS5jb20+DQo+IFNlbnQ6IFR1ZXNkYXksIERlY2VtYmVyIDgsIDIwMjYgMTI6
MzMgQU0NCj4gVG86IFBldGVyIFppamxzdHJhIDxwZXRlcnpAaW5mcmFkZWFkLm9yZz47IEluZ28g
TW9sbmFyDQo+IDxtaW5nb0ByZWRoYXQuY29tPjsgQXJuYWxkbyBDYXJ2YWxobyBkZSBNZWxvIDxh
Y21lQGtlcm5lbC5vcmc+Ow0KPiBOYW1oeXVuZyBLaW0gPG5hbWh5dW5nQGtlcm5lbC5vcmc+OyBJ
YW4gUm9nZXJzDQo+IDxpcm9nZXJzQGdvb2dsZS5jb20+DQo+IENjOiBCZXNhciBXaWNha3Nvbm8g
PGJ3aWNha3Nvbm9AbnZpZGlhLmNvbT47IFN0ZXBoYW5lIEVyYW5pYW4NCj4gPGVyYW5pYW5AZ29v
Z2xlLmNvbT47IE1hcmsgUnV0bGFuZCA8bWFyay5ydXRsYW5kQGFybS5jb20+Ow0KPiBBbGV4YW5k
ZXIgU2hpc2hraW4gPGFsZXhhbmRlci5zaGlzaGtpbkBsaW51eC5pbnRlbC5jb20+OyBKaXJpIE9s
c2ENCj4gPGpvbHNhQGtlcm5lbC5vcmc+OyBBZHJpYW4gSHVudGVyIDxhZHJpYW4uaHVudGVyQGlu
dGVsLmNvbT47IEpvaG4gR2FycnkNCj4gPGpvaG4uZ2FycnlAbGludXguZGV2PjsgV2lsbCBEZWFj
b24gPHdpbGxAa2VybmVsLm9yZz47IEphbWVzIENsYXJrDQo+IDxqYW1lcy5jbGFya0BsaW5hcm8u
b3JnPjsgTWlrZSBMZWFjaCA8bWlrZS5sZWFjaEBhcm0uY29tPjsgTGVvIFlhbg0KPiA8bGVvLnlh
bkBsaW51eC5kZXY+OyBsaW51eC1wZXJmLXVzZXJzQHZnZXIua2VybmVsLm9yZzsgbGludXgtYXJt
LQ0KPiBrZXJuZWxAbGlzdHMuaW5mcmFkZWFkLm9yZzsgbGludXgta2VybmVsQHZnZXIua2VybmVs
Lm9yZzsgQ2h1bi1Uc2UgU2hhbw0KPiA8Y3RzaGFvQGdvb2dsZS5jb20+DQo+IFN1YmplY3Q6IFtQ
QVRDSF0gcGVyZiB2ZW5kb3IgZXZlbnRzIGFybTY0OiBBZGQgVGVncmE0MTAgVUNGIFNMQyByZWFk
DQo+IGhpdC9taXNzIG1ldHJpY3MNCj4gDQo+IA0KPiBBZGQgTDMgKFN5c3RlbSBMZXZlbCBDYWNo
ZSwgU0xDKSByZWFkIGFjY2VzcyByYXRlLCBoaXQgcmF0ZSwgYW5kIG1pc3MNCj4gcmF0ZSBtZXRy
aWNzIHRvIE5WSURJQSBUZWdyYTQxMCdzIHVuY29yZS11Y2YuanNvbiB1c2luZw0KPiBVQ0ZfU0xD
X0FDQ0VTU19SRA0KPiBhbmQgVUNGX1NMQ19ISVRfUkQuIE9uIFRlZ3JhNDEwLCB0aGUgU0xDIGlu
IHRoZSBVbmlmaWVkIENvaGVyZW5jZSBGYWJyaWMNCj4gKFVDRikgc2VydmVzIGFzIHRoZSBwZXIt
c29ja2V0IHVuaWZpZWQgTDMgY2FjaGUuDQo+IA0KPiBUaGUgbWV0cmljcyBhcmUgcGxhY2VkIGlu
IE1ldHJpY0dyb3VwICJVQ0ZfU0xDO2wzIjoNCj4gDQo+ICAgdWNmX3NsY19yZF9hY2Nlc3Nlczog
TDMgKFNMQykgcmVhZCBhY2Nlc3NlcyBwZXIgc2Vjb25kLg0KPiAgIHVjZl9zbGNfcmRfaGl0X3Jh
dGU6IEwzIChTTEMpIHJlYWQgaGl0IHJhdGUgKCUpLg0KPiAgIHVjZl9zbGNfcmRfbWlzc19yYXRl
OiBMMyAoU0xDKSByZWFkIG1pc3MgcmF0ZSAoJSkuDQo+IA0KPiBDbGFtcCB0aGUgZGVub21pbmF0
b3Igb2YgdWNmX3NsY19yZF9oaXRfcmF0ZSBhbmQgdWNmX3NsY19yZF9taXNzX3JhdGUgdG8NCj4g
bWF4KFVDRl9TTENfQUNDRVNTX1JELCBVQ0ZfU0xDX0hJVF9SRCkgc28gaGl0IHJhdGUgc3RheXMg
PD0gMTAwJSBhbmQNCj4gbWlzcw0KPiByYXRlIHN0YXlzID49IDAlIHVuZGVyIGNvdW50ZXIgbXVs
dGlwbGV4aW5nIG9yIGJvdW5kYXJ5IHNrZXcsIHdoaWxlDQo+IGtlZXBpbmcgdWNmX3NsY19yZF9h
Y2Nlc3NlcyBvbiB0aGUgc2luZ2xlIGV2ZW50IFVDRl9TTENfQUNDRVNTX1JELg0KPiANCj4gU2ln
bmVkLW9mZi1ieTogQ2h1bi1Uc2UgU2hhbyA8Y3RzaGFvQGdvb2dsZS5jb20+DQo+IC0tLQ0KPiAg
Li4uL2FyY2gvYXJtNjQvbnZpZGlhL3Q0MTAvdW5jb3JlLXVjZi5qc29uICAgIHwgMjcNCj4gKysr
KysrKysrKysrKysrKysrKw0KPiAgMSBmaWxlIGNoYW5nZWQsIDI3IGluc2VydGlvbnMoKykNCj4g
DQo+IGRpZmYgLS1naXQgYS90b29scy9wZXJmL3BtdS1ldmVudHMvYXJjaC9hcm02NC9udmlkaWEv
dDQxMC91bmNvcmUtDQo+IHVjZi5qc29uIGIvdG9vbHMvcGVyZi9wbXUtZXZlbnRzL2FyY2gvYXJt
NjQvbnZpZGlhL3Q0MTAvdW5jb3JlLQ0KPiB1Y2YuanNvbg0KPiBpbmRleCA5Y2I5NjRmN2M1M2Qu
LjhkZjI0OThkYTQ5YiAxMDA2NDQNCj4gLS0tIGEvdG9vbHMvcGVyZi9wbXUtZXZlbnRzL2FyY2gv
YXJtNjQvbnZpZGlhL3Q0MTAvdW5jb3JlLXVjZi5qc29uDQo+ICsrKyBiL3Rvb2xzL3BlcmYvcG11
LWV2ZW50cy9hcmNoL2FybTY0L252aWRpYS90NDEwL3VuY29yZS11Y2YuanNvbg0KPiBAQCAtNzYw
LDUgKzc2MCwzMiBAQA0KPiAgICAgICAgICAiQnJpZWZEZXNjcmlwdGlvbiI6ICJBdmVyYWdlIFNM
Qy10by1tZW1vcnkgd3JpdGUgYmFuZHdpZHRoIGZvcg0KPiByZW1vdGUgbWVtb3J5LCBmb3IgdHJh
ZmZpYyBpbml0aWF0ZWQgYnkgYSByZW1vdGUgc29ja2V0LiIsDQo+ICAgICAgICAgICJQdWJsaWNE
ZXNjcmlwdGlvbiI6ICJBdmVyYWdlIFNMQy10by1tZW1vcnkgd3JpdGUgYmFuZHdpZHRoIGZvcg0K
PiByZW1vdGUgbWVtb3J5LCBmb3IgdHJhZmZpYyBpbml0aWF0ZWQgYnkgYSByZW1vdGUgc29ja2V0
LiBJbmNsdWRlcyB3cml0ZS0NCj4gYmFja3MsIGF0dHJpYnV0ZWQgYXMgZGVzY3JpYmVkIGZvciBV
Q0ZfU0xDX1dCLiBEYXRhLWJlYXJpbmcgc25vb3ANCj4gcmVzcG9uc2VzIHRvIGV2aWN0aW9ucyBi
eSBhIGhvbWUgU0xDIGluIGFub3RoZXIgc29ja2V0IG9yIGEgY29ubmVjdGVkDQo+IEdQVSdzIEdM
MiBhcmUgbm90IGNvdW50ZWQgKHNlZSBVQ0ZfU0xDX1dCKS4iLA0KPiAgICAgICAgICAiVW5pdCI6
ICJudmlkaWFfdWNmX3BtdV8iDQo+ICsgICAgfSwNCj4gKyAgICB7DQo+ICsgICAgICAgICJNZXRy
aWNOYW1lIjogInVjZl9zbGNfcmRfYWNjZXNzZXMiLA0KDQpUaGlzIGNhbiBiZSByZWFkIGFzIGEg
Y291bnQuIEhvdyBhYm91dCB1Y2Zfc2xjX3JkX2FjY2Vzc19yYXRlPw0KDQo+ICsgICAgICAgICJN
ZXRyaWNHcm91cCI6ICJVQ0ZfU0xDO2wzIiwNCj4gKyAgICAgICAgIk1ldHJpY0V4cHIiOiAiZF9y
YXRpbyhVQ0ZfU0xDX0FDQ0VTU19SRCwgZHVyYXRpb25fdGltZSkiLA0KPiArICAgICAgICAiU2Nh
bGVVbml0IjogIjFhY2Nlc3NlcyBwZXIgc2VjIiwNCg0KQ291bGQgd2UgdXNlICIxcmVxdWVzdHMg
cGVyIHNlYyIgdG8gbWF0Y2ggdGhlIGRlc2NyaXB0aW9uIGJlbG93Pw0KDQo+ICsgICAgICAgICJC
cmllZkRlc2NyaXB0aW9uIjogIkF2ZXJhZ2UgTDMgKFNMQykgcmVhZCBhY2Nlc3NlcyBwZXIgc2Vj
b25kLiIsDQo+ICsgICAgICAgICJQdWJsaWNEZXNjcmlwdGlvbiI6ICJBdmVyYWdlIEwzIChTeXN0
ZW0gTGV2ZWwgQ2FjaGUsIFNMQykgcmVhZA0KPiBhY2Nlc3NlcyBwZXIgc2Vjb25kIGFjcm9zcyBh
bGwgc291cmNlcyBhbmQgZGVzdGluYXRpb25zLiBPbiBUZWdyYTQxMCwgdGhlDQo+IFNMQyBpbiB0
aGUgVUNGIHNlcnZlcyBhcyB0aGUgcGVyLXNvY2tldCB1bmlmaWVkIEwzIGNhY2hlLiIsDQoNCkJv
dGggZGVzY3JpcHRpb25zIGNhbiBiZSByZWFkIGFzIGFjY2Vzc2VzIG1hZGUgYnkgdGhlIFNMQy4g
TWF5IEkgc3VnZ2VzdDoNCg0KICBCcmllZjogIkF2ZXJhZ2UgcmF0ZSBvZiBpbmJvdW5kIHJlYWQg
cmVxdWVzdHMgdG8gdGhlIFNMQyAoTDMgY2FjaGUpLiINCiAgUHVibGljOiAiQXZlcmFnZSByYXRl
IG9mIGluYm91bmQgcmVhZCByZXF1ZXN0cyB0byB0aGUgU0xDIChMMyBjYWNoZSksIGluDQogIHJl
cXVlc3RzIHBlciBzZWNvbmQsIGFjcm9zcy4uLg0KDQpUaGUgb3RoZXIgdHdvIG1ldHJpY3MgaGF2
ZSB0aGUgc2FtZSBhbWJpZ3VpdHkuIE1heWJlIHJlcGhyYXNlIGl0IHdpdGg6DQoiUGVyY2VudGFn
ZSBvZiBpbmJvdW5kIHJlYWQgcmVxdWVzdHMgYWNyb3NzIGFsbCBzb3VyY2VzIGFuZA0KZGVzdGlu
YXRpb25zIHRoYXQgaGl0L21pc3MgdGhlIFNMQyAoTDMgY2FjaGUpIC4uLiINCg0KPiArICAgICAg
ICAiVW5pdCI6ICJudmlkaWFfdWNmX3BtdV8iDQo+ICsgICAgfSwNCj4gKyAgICB7DQo+ICsgICAg
ICAgICJNZXRyaWNOYW1lIjogInVjZl9zbGNfcmRfaGl0X3JhdGUiLA0KPiArICAgICAgICAiTWV0
cmljR3JvdXAiOiAiVUNGX1NMQztsMyIsDQo+ICsgICAgICAgICJNZXRyaWNFeHByIjogImRfcmF0
aW8oVUNGX1NMQ19ISVRfUkQsIG1heChVQ0ZfU0xDX0FDQ0VTU19SRCwNCj4gVUNGX1NMQ19ISVRf
UkQpKSIsDQo+ICsgICAgICAgICJTY2FsZVVuaXQiOiAiMTAwJSIsDQo+ICsgICAgICAgICJCcmll
ZkRlc2NyaXB0aW9uIjogIkwzIChTTEMpIHJlYWQgaGl0IHJhdGUuIiwNCj4gKyAgICAgICAgIlB1
YmxpY0Rlc2NyaXB0aW9uIjogIlBlcmNlbnRhZ2Ugb2YgTDMgKFN5c3RlbSBMZXZlbCBDYWNoZSwg
U0xDKSByZWFkDQo+IHJlcXVlc3RzIGFjcm9zcyBhbGwgc291cmNlcyBhbmQgZGVzdGluYXRpb25z
IHRoYXQgaGl0IGluIHRoZSBTTEMncyBMMyBjYWNoZSBvcg0KPiBpbiBhIHBlZXIgcmVxdWVzdGVy
IGNhY2hlLiIsDQo+ICsgICAgICAgICJVbml0IjogIm52aWRpYV91Y2ZfcG11XyINCj4gKyAgICB9
LA0KPiArICAgIHsNCj4gKyAgICAgICAgIk1ldHJpY05hbWUiOiAidWNmX3NsY19yZF9taXNzX3Jh
dGUiLA0KPiArICAgICAgICAiTWV0cmljR3JvdXAiOiAiVUNGX1NMQztsMyIsDQo+ICsgICAgICAg
ICJNZXRyaWNFeHByIjogImRfcmF0aW8obWF4KFVDRl9TTENfQUNDRVNTX1JELCBVQ0ZfU0xDX0hJ
VF9SRCkgLQ0KPiBVQ0ZfU0xDX0hJVF9SRCwgbWF4KFVDRl9TTENfQUNDRVNTX1JELCBVQ0ZfU0xD
X0hJVF9SRCkpIiwNCj4gKyAgICAgICAgIlNjYWxlVW5pdCI6ICIxMDAlIiwNCj4gKyAgICAgICAg
IkJyaWVmRGVzY3JpcHRpb24iOiAiTDMgKFNMQykgcmVhZCBtaXNzIHJhdGUuIiwNCj4gKyAgICAg
ICAgIlB1YmxpY0Rlc2NyaXB0aW9uIjogIlBlcmNlbnRhZ2Ugb2YgTDMgKFN5c3RlbSBMZXZlbCBD
YWNoZSwgU0xDKSByZWFkDQo+IHJlcXVlc3RzIGFjcm9zcyBhbGwgc291cmNlcyBhbmQgZGVzdGlu
YXRpb25zIHRoYXQgbWlzcyBpbiB0aGUgU0xDJ3MgTDMgY2FjaGUNCj4gYW5kIHBlZXIgcmVxdWVz
dGVyIGNhY2hlcy4iLA0KPiArICAgICAgICAiVW5pdCI6ICJudmlkaWFfdWNmX3BtdV8iDQo+ICAg
ICAgfQ0KDQpTaW5jZSBoaXQvbWlzcyBhcmUgcGVyY2VudGFnZXMsIGhvdyBhYm91dCByZXBsYWNp
bmcgInJhdGUiIHdpdGggInJhdGlvIiwgaS5lDQp1Y2Zfc2xjX3JkX2hpdF9yYXRpbyBhbmQgdWNm
X3NsY19yZF9taXNzX3JhdGlvPw0KQW5kIG9uIHRoZSBicmllZiBkZXNjcmlwdGlvbiwgZS5nOiAi
SGl0IHJhdGlvIG9mIGluYm91bmQgcmVhZCByZXF1ZXN0cyB0byB0aGUgU0xDLi4uIg0KDQpSZWdh
cmRzLA0KQmVzYXINCg0KPiAgXQ0KPiAtLQ0KPiAyLjU2LjEuOTg3LmcyZWMwYWI0MjYwLWdvb2cN
Cg0K
