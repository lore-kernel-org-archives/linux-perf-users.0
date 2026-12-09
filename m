Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796810007;
	b=qBH1aJwswzUnbmm02rIO6+Fq5Ii4l8OfWvKGVkCwJDq5XI2Nbxmcu8HnhE0XLydzJmki
	 bHcgwmr7WQT8nf8NxpZHuZycBUntMs8b/Mw3d5Z/h8kQjsAF5cQdRPKcIq8KVGkWWNh2Q
	 ykDdqoNCGy9/W0/QpAKGU8kYyO2eUvErfAReCQfkEvuK7RQHSHCiQcGgwthnoUyk4StfD
	 4b55jgQvllvAUZgXqRiT6NOwf98ISAjtUPho39gI4Z+pGOuPjjvCYx8H90LxUif2mKH3R
	 LhrJMvzaP+PvojkbMEApn3aeIizcJMMskVvO407dYSLgf/2wmwh/46X7PJQMZuXGplg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810007;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=zxa3yemQYSZ+dwmkRpKkIQeH72FKGaIQkKgGVzQzWus=;
	b=JVwZGXqjerQS5mjw/m5JM2QBf1TNYbME4H6qDcS6AvzalUXC2s06QEyBMBpaTL2Z0uoT
	 +QLyh1mVwsI85P+YKwnhcBYmx4o6e2szAvT5bRUM0zq0OKVp5RHrpnaGQPiRRrUypuBbZ
	 lH3kIl7M1n7dHjaGPuATNZOzBui/d8a/5Fs4AhTx4e9FUe7BYgPiwjmi/gMrEnv1pMaMX
	 qQVt/yPEUwmPD+7IxL0c8loZYk0DysuTNMYr/URlNZt6mZacBADo4fMhdhe+KvSbrphbY
	 EjJ+V/v4sm2on/JUuW3Z7Y3AMihsTY2KuEDgzK0mrOOMlAlp0eI0TSNOhLN/+5mFD5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mobileye.com;
	spf=pass smtp.mailfrom=mobileye.com;
	dkim=pass header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=selector1 header.b=mPkjEpS1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.40
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013040.outbound.protection.outlook.com [40.107.162.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A906606A31D;
	Wed,  9 Dec 2026 09:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A906606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mobileye.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mobileye.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=selector1 header.b=mPkjEpS1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YzY+CENUA+nVpQeDFh2sNqoaAw+5JEkgbsAZyu4HSD1ukv/mJeXCL1BdWXg+1zuzYL/rvPYM0bfWLy1aoiHNLCZ5pXzFltixmmCyw+zojR5+ssMK7E3p4K3tBXscrhB/JdTkXqYvWKe/XNCoGbIc5B2tkzd5/NpILSZvE26hNC7BaNJLSZf0Q6lRxVu0sFVfFilh1o9+Wse4UIrnrlNYi7GwTgr96OCKX3NfbW7fRjFTa/7JKFLbrWdzffyEThFtqVigFsLGDSfkvFAaQoXNb5RCnLbQNZb0oCdJ8/kc/k8S1yKQxrHq4J1fZC6PaDpEtPjVvWOYgMPDfDmgft/8sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zxa3yemQYSZ+dwmkRpKkIQeH72FKGaIQkKgGVzQzWus=;
 b=PdcDkif3RbD3n0qY8kjUxt85XMl1Froh4QTj6ONLB9fGkIjpwSr7+TECIfO6NJqG9z035t7yGOy2nFAPD+jn+G53F6PUvv3UKNOTT+FNtc+9ny7r0ZMl50VndfTZ3brMqL/sqemkRp7C7OjJR8jVVNQkevR5T+EqH/j95AF3AsgtgkbjKR7cVa8jrLRJzQOEjlzoHQKJdB18Z3QhBAixq66UPs97gYt/a9ywaX7E26g8an9M3Fv/LHslYQDCyVFbqB6y6OyAXOk9zqBpq1NzyGzUXcCFvVVxOJyJsC1J1TsQl4D+KrpNTKUlXUWsUbZbFUKqxDGdAolvVOXcZfOfQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mobileye.com; dmarc=pass action=none header.from=mobileye.com;
 dkim=pass header.d=mobileye.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mobileye.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zxa3yemQYSZ+dwmkRpKkIQeH72FKGaIQkKgGVzQzWus=;
 b=mPkjEpS1IPhLti3DhJpeBtvibamU4hharmeDkqui7/M6RzOOn6d2A72eViH/cffnzy3W/sQizm+AP+NzdM7+hynsc0CEuqKnMW7yt4lxTuqaghe8bCfNigPhFht/Snny/VgrtJFm+EJ+HxWK5yh8g6iuQ5oANuSltZuBl4yixwE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mobileye.com;
Received: from ZR6PR09MB889505.eurprd09.prod.outlook.com
 (2603:10a6:910:e0::22) by AM0PR09MB3683.eurprd09.prod.outlook.com with HTTP
 via P2P; Wed, 9 Dec 2026 09:53:22 +0000
Received: from ZR6PR09MB889505.eurprd09.prod.outlook.com
 ([fe80::9006:1164:b51f:23a2]) by ZR6PR09MB889505.eurprd09.prod.outlook.com
 ([fe80::9006:1164:b51f:23a2%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 09:53:22 +0000
Message-ID: <8e523f8c-584a-4f15-979c-29d9234d4668@mobileye.com>
Date: Wed, 9 Dec 2026 11:53:19 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/6] dt-bindings: perf: Add Arteris FlexNoC interconnect
To: Rob Herring <robh@kernel.org>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, =?UTF-8?Q?Beno=C3=AEt_Monin?=
 <benoit.monin@bootlin.com>, Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-mips@vger.kernel.org
References: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
 <20261130-flexnoc-pmu-v1-2-76c1ecf6f188@mobileye.com>
 <20261208151536.GA89448-robh@kernel.org>
Content-Language: en-US
From: Vladimir Kondratiev <Vladimir.Kondratiev@mobileye.com>
In-Reply-To: <20261208151536.GA89448-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0510.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:3da::13) To ZR6PR09MB889505.eurprd09.prod.outlook.com
 (2603:10a6:910:e0::22)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: ZR6PR09MB889505:EE_|AM0PR09MB3683:EE_
X-MS-PublicTrafficType: Email
client-request-id: f1e77769-ea09-4cd1-adc1-2a83fae34093
request-id: 896afa55-b470-4686-4450-08df55da42ca
X-MS-Office365-Filtering-Correlation-Id: 896afa55-b470-4686-4450-08df55da42ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|18002099003|22082099003|261022075727099003|261026121527099003|10067099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	evVfG1++lZubsPg2CBo8CwJI1VAVQrQAKW5BBHh+fQtWnJPq/2QxqoVkBvAhw0bYrEukMgSV+2J4wcuaJTFP5RQckph6I1x9Ug0a4ETx0fSzz8Zg9THDnCLOHSqz5jgntpM1bsQVuzRfsK4nNpNlhiwlJSHSzCIUzoMB4z4fiFA+bGz9o6ukMVqoUOUzEyaYMMU6Yhhu8h796PVH89Mk6DOMP7KgYPUIhGuVrVwWcRlQx949tUzClrRNv5xKo4VJepnwOrPWA0ofOU3/zYMPPluIOl5c261llFirShAcdwczQB9WUbVc1oRHpf9z25ddpJi5eN7GexjkWqe6lR9OFqk6x43GDa+zrlCUAANlt1ki+6g5+1JSFqJJ2eA/jjtEsr1wl/1V18MO8A2Xysh1iynhaN/gBitr5yy9+Vm2yOL67AdokjmU88EuyDB/cvq0NuaiR2a5FQD+eh+F5BPnfZOTvRRgPdUzGYJtLOAI9plF6QaNYKtUWHnWKsE0IKk6luVmFPPUToIqJ7FVqaUaodeMevR68FEdIBShvQFJRj2CjDqXcSbvOUU3553Fp73IgaZudo/waqyYXviKb61Il8ngLOoFrj+rAETAXKwf5sr091Pp5d6EyOIAEIiwIlc+4WcQj1VhsxtfnttoXu3k3+3LgE9lc+Mxbcw/krsPS/Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(18002099003)(22082099003)(261022075727099003)(261026121527099003)(10067099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aUNjcEJLTk5PVDdBdU1hSVQwSGw4OWE2T3p2bC8xeEM1TTREeStGWEgwcURL?=
 =?utf-8?B?KzQ0SkZpSTZtVTZRK2FQL1lCaVNtemNzNjZlZ29tN1dGSmlqQWs0dmhmZUQ2?=
 =?utf-8?B?VkVlMkY1MjBneXdTbVl6eTlMOGU0TjYvdWF3MXhZN3AwS1M5UnZQSjRhbzVV?=
 =?utf-8?B?aXpldFIwSUxHbFEvcjc4UFBJUjdidDd5MWJzMGZLRXBLWTlsK3R0VlRUVmdw?=
 =?utf-8?B?U2JCNWZ6Q0ZML1EwVldwMXRjblZ2L3dBTVpBa013Qno3SThteHc3WHRTV1Aw?=
 =?utf-8?B?WTRlcEFxR0VPOFVCKzVzOGltSkRZdDEvcWk3L2pQaGR5UmUrK0ltRDdKZVdK?=
 =?utf-8?B?THRPYWhZSnplVDdyeHpsdFNrVmZWazJ3ZWorcHdVUFJvMUhDa1o2R2tSTGpI?=
 =?utf-8?B?UFhqdThFVlN3QVJxVXJZd25xWnlBK29tcjdxd3NuUGdqT3JWajUxSlBFVHhW?=
 =?utf-8?B?UFN0MGRWd2dsSG9YM2dMOVR5VGxQeWZEd0tOY3laNCtOT0dHclE3VG82Yndl?=
 =?utf-8?B?bVRCOHZEaDdHOUE0dkwxcE50K011bmhaSnVzWWVXNkUvUVM2aUFFU2VYblJ0?=
 =?utf-8?B?WXYwSmlTRXllbzdaZlB1ZTQwdW44Rm5NWVExczdDbjJQbHAzSmdibzRCZDFG?=
 =?utf-8?B?dXM5WUhTdWJ3MUpxSXMvU3ZDMGZDRUJxdkQ2Skx2Y2VlVCsrVTdHV1o3T0ZX?=
 =?utf-8?B?SXppY0FMMnBBNzJ5eDgwdStCQjBYNHhMdUREbzJwbXhQVVJMOVJaM3dQR3VB?=
 =?utf-8?B?MU14aHk1Ulhqc3JNbkdqeUI3TlcybFVIanhIVUs2TnUxMlY3Mjd1aE5US2ww?=
 =?utf-8?B?OFhmSXhvNGdmRXh6NjdWcWl2ZTkyUnRldEVyZUdTcFhJNGowVFZEL1hkcEph?=
 =?utf-8?B?Umd4T20zRUZXY3JlY1lNMm5BT2ZET1NEYitaNWtkdEpQakdrMHRVcGxvMWIr?=
 =?utf-8?B?WFBKblFzcEdDWGhaWnlpR2dwU2kyamNsZGUvQlNKOFpjVVVtRkZyY3IwdmNN?=
 =?utf-8?B?RS9Qd0xJNHdPcXRGcjlTTEZBYml1eWNlZXBXckZkRVExR1Flb0RLZXFIQUI5?=
 =?utf-8?B?RVE0b0JLS0JIVkhTblFRdUYzS2VuTEJSQzRjSXBLQ3ZsdlFRelg3YTBVNzFF?=
 =?utf-8?B?ZE5sWFZrYnR3VXV2NmhNZE5hdTZ3SE5scTNvaXR1aFpEYitWZHZwRTNaUUtR?=
 =?utf-8?B?MVZ5eWJJREZvSlF1MnlCWndCK0MzVUMrRGpQSXFVK3Rrd29vbmhOMnRzVS9J?=
 =?utf-8?B?LzZkeS95NkRFV1VRbEs2V0xjRGI4Y2JNWXB3M2pJTEJYVFJPZzltNWhDMlUv?=
 =?utf-8?B?NC9Kb0JEVVZuZzhmYTVZdjZoY2FtSEloQ2RUUjFONUxNZndXVTZmMTlGS2s3?=
 =?utf-8?B?MEJ5Z2pYUTg4Z0Iwb2lUejhWWkZkZStFditMZ0h6UnFrQ2lxbmw4Mk8yMWpq?=
 =?utf-8?B?UVFxOTd0UkMrbndhUmVhSUpYaHBWUG5RRUpmM1o5cTJvR1ErdFJxaHc4MXdK?=
 =?utf-8?B?SW9tcXpPbEhjMTF6cHllbEFmR3U2ZkEzbThhY1F2Z1VrdWFVK2grWE1BVXp6?=
 =?utf-8?B?QXppL3lwcE1XeHVrL2NLVWFwazJZTkVzazVNaHEyNXpZWkpQMi9sMURuQTVD?=
 =?utf-8?B?c1prV3lrZW5yMXBzR01mZ1ZhOEYrS2FoRXFtbDJaQTRjZUhFeHV1T0daVEZw?=
 =?utf-8?B?Q1NFNWZ5RjZZR2pTY2o4S01WYkU2UnhXeFB1c3FrSnhDMWhMYXIzeW1aQkpE?=
 =?utf-8?B?MG5hdlRKY2JVUW9BVFB0Y0tYYUsvOThFRVBUd2dJcnM3b3YrU1dETXlwR28r?=
 =?utf-8?B?bzFhMTRpNEdsWTFlKzNrVkwyNThPWnZJSG5SVFZPazFjdXZGTjVKZFlkTjVw?=
 =?utf-8?B?YUxVYWl2UWZnSGdvK01wZjI2ZXV4UG1Fd3pWM0tVVWRmT0FPS052UUk4dStj?=
 =?utf-8?B?TGJjZ2tianpvcEszM0pOSkx4OU5PNHIyUngvMndHVzZqTGM2d01qVWlXLy9i?=
 =?utf-8?B?bVh2d0x5ZUs0bGZ3aHlLbHVNc3dBVWdiL2k4Sm1oMm9STG1vdktZZG9SSFBn?=
 =?utf-8?B?MWJnMlJmSDFNR3J2ZmNBKzJUdTRWUEloanFCSnpxOVhYRXF4dHFNRGh4dzNv?=
 =?utf-8?B?NTF1aEhhcnBLUGRvQlk2eXhmSThvUlk2SnhkK0pqT0FIVG14S1BZTlNZZFRP?=
 =?utf-8?B?UHRKczJLTldQRzlLZDgxUmRaMExhdE5JQ0RGYWUwdTl5UDJ5M1FyZlVRdHNH?=
 =?utf-8?B?SkFGVVBCQ2h4c01vbTduSVQydHdyQ3h2TTA0cUhzQlVrL0tSa2JVQjhKZVFq?=
 =?utf-8?B?OEhOZGxsd3Z4VlBhcXVWa1FnOW5zTTJ0cFVNVnp1aW1hZzRuMm5yUT09?=
X-OriginatorOrg: mobileye.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 896afa55-b470-4686-4450-08df55da42ca
X-MS-Exchange-CrossTenant-AuthSource: ZR6PR09MB889505.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:53:22.3000
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f85ba13-6953-46a6-9c5b-7599fd80e9aa
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0cC8xQfKVDeEYRmtXhnHlYHaN8f88efRXjl/Dq/btzLZiLNR9e9eHl5vEzF4mbBmnaPs+HqKGbln7BdFo4qy2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR09MB3683

On 12/8/26 17:15, Rob Herring wrote:
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - items:
>> +          - enum:
>> +              - mobileye,eyeq6h-flexnoc
>> +          - const: arteris,flexnoc
>> +      - const: arteris,flexnoc
> Drop the single compatible.
Done, scheduled for the next version

Thanks, Vladimir
