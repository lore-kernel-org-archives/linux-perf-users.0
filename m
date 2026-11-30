Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796045335;
	b=wlR3vvnQBZ4/XD397TTAFgRXZt/bmptx+xAKPmbHB3SMvtpOU0Ji4TX4g3CDKsCAYtIl
	 9Z2YlFvQ6jPL3f4KoxxRzm7+mJl20XyZcfQttQ5UKlOQfPBbZ+fiWWQmW8W15MZELZp8i
	 EJzHxYO/N3QZRK4pEETlI9z9+yzYdxtECCCIyPiG3G8Or6vDewc9YFfxNP09mDx4fPnXt
	 ifqMPGT6gR7lTSNvnwSx+NO5ZdBO6gdV9+1jvvh9Z9kWrr0HKdOScpuOZdEsVmPuZqpsK
	 BNiEZIRvahKq347rUYNt3gIxmfH2eRg9qka/FGGrTO1v9qQUzo3wX7QxMfyI7i5bVDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045335;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cdB52VdLnz3VQx1MVvj7Xda7G7vkmA1BTeulAVVoFP4=;
	b=0laD+OljjJx0f/9hQ6pB2yPenPtBx2NuAblBkUUGqhrtlLm8vsRmOL1Y0kVKj0vMzYNN
	 IrfIjjIbFvS+3Iq0Bc4JrSdZVIL6fSmlI82DNra/F2Fsj6f9JgxmSGTMKNNqoddW7x1nV
	 fx10SeyrH11dzjO3wqlp4N7fAfbyFZrfQ2Rf6ocGgMwimpbbqeNPAvNjJNgKknzD9JMaC
	 mP50Fx+Bs3a8l86SLAEcZjP9nbHfWZmHLFMnL2/5vZBxjz5jv9b9WNmcmq/+s0RYIE0DZ
	 6hHNF3qEcZPI8H+uSb2L0UjvLEECn1ACi/45cH62GlOg+4z5ifOYzxTTCDzphYn3zNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mobileye.com;
	spf=pass smtp.mailfrom=mobileye.com;
	dkim=pass header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=selector1 header.b=nxlS3UWv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.19
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013019.outbound.protection.outlook.com [40.107.162.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F284606A31C;
	Mon, 30 Nov 2026 13:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F284606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mobileye.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mobileye.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=selector1 header.b=nxlS3UWv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AbhoIfiN1FDiSX0QdW/PaCsMmnTo4cJ1TFNv7ImLxvFeBdK8CnxGgzSJy5MYUD3XucNLX3UGXXquYAs2LUJAaWjCzJTKgwcL+EeFCZGhwcaZ5uQjhlRqt2nM167nN+N4hpPMKX0XB1ksskUJLSEabd7urjJV7uL52CS/ao1uj/1RViCnIIFUkGu+ly5DHAimsgZLkILa1zFaChRck3UDbBKoRjZA91jtE4yMZdh5WjVxkHjfBm2a+GuKMAlYTgOWKP1l2U6lGvqWFUNrLksd+sMiYiPTenGX9xqsmgbIKc4MDDrKyYRQv/jQMQXocmltahtbyef4o3F4GsylmbF5CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cdB52VdLnz3VQx1MVvj7Xda7G7vkmA1BTeulAVVoFP4=;
 b=Dhswf4ebgROhI0V1+ntmhaV8vdhAGLObHzDlOBGA/lFCuMT8557KzQlbyPvsjqModvZLhVDw0bYJ9DNpiDCotZE4hlmyO5Rva15EzrpngAyX541FcfNDLTBW/scKjBBu0E+S1LJOBFbz620IBSHfhpuOfufXpLenlziaTEwpiDrfjUT7w0oHIWN4O6q8Yslx/gJuE39hI7W1g6/YSAJ58OxfxW9A1kTx3Rb5rs2zot92rjBjK/qcTRJDpqdpdzLUgTR/2Am6wxo1Ihp1YTEYKo3DkCONsN/M4DliV4khgbj52QHWii1LXi41Jke2/d/XLct4MFV4S5MD1ulNf3YnYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mobileye.com; dmarc=pass action=none header.from=mobileye.com;
 dkim=pass header.d=mobileye.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mobileye.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cdB52VdLnz3VQx1MVvj7Xda7G7vkmA1BTeulAVVoFP4=;
 b=nxlS3UWva0ztHKDRo3oAymLkxoAgiRE+Gc6vJtyKZICOiANsc95Sv2+OMBYRi2LOU7crDsgNdPMbQQhhy79QwVn/K7+j6l5DTTbdKkM66hi2ggmBjvQ4cxJvVmFiEySo2xszpJVw+ziRCh4hzz/Rr20iO7tPYE28ymzarJSg+Io=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mobileye.com;
Received: from ZR6PR09MB889505.eurprd09.prod.outlook.com
 (2603:10a6:910:e0::22) by MI9PR09MB877366.eurprd09.prod.outlook.com
 (2603:10a6:290:cc::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 13:28:49 +0000
Received: from ZR6PR09MB889505.eurprd09.prod.outlook.com
 ([fe80::9006:1164:b51f:23a2]) by ZR6PR09MB889505.eurprd09.prod.outlook.com
 ([fe80::9006:1164:b51f:23a2%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 13:28:49 +0000
Message-ID: <89f731ba-9215-424b-b8ac-2ee4f011e273@mobileye.com>
Date: Mon, 30 Nov 2026 15:28:45 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/6] perf: Add Arteris FlexNoC packet probe PMU driver
To: sashiko-reviews@lists.linux.dev
Cc: linux-perf-users@vger.kernel.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
References: <20261130-flexnoc-pmu-v1-0-76c1ecf6f188@mobileye.com>
 <20261130-flexnoc-pmu-v1-3-76c1ecf6f188@mobileye.com>
 <sashiko-outbox-241160@kernel.org>
Content-Language: en-US
From: Vladimir Kondratiev <Vladimir.Kondratiev@mobileye.com>
In-Reply-To: <sashiko-outbox-241160@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TLZP290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::17) To ZR6PR09MB889505.eurprd09.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR6PR09MB889505:EE_|MI9PR09MB877366:EE_
X-MS-Office365-Filtering-Correlation-Id: 514dbe25-54af-4c27-64c5-08df4ee5de04
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	jq6bCyELLBsOW87rZxSzJxPMLBwfcGF8NxmGDgsxSAvJ53ihO8D4rbsr28Kv8VOCjr7MSXia50Fv015OEjHsTGAMdabceEYO44NvSxS95CogtA8+N7VA9M+1ck6nMiFeATEVpou+xW81OlksecpVLojwb7xFTgH1IAVra5iwdx6H6btzS/KC+Bl1SomYxRdc8jX4WY3G9efxNvs4H5dM7kc3pCyOPogQlybyKq4lbVjeDYIPcdrMDjbS1yjeuR8l4CQXxO0TTF1MSlJ8B+rb/bsz0LNgeCWxVBzNLhnD6yttb/bJt99182ciC8UuobcXGVZ2e22VwXqm3X4CA3shttvgxBDxoM1uyr3EjAGXzBL9mhg/4mA/Z0tEq8gL8E+YxQ4HgZTMTiXDmPYWjSF54Bk/QHNV+lgSicZimCJg9n/qYDdvYcEcQvvuSBBEUJeJEWL1nMW7elW42wZDcuBoMAtms/P4LgDFzmcXL+qwJaOlRUOfn8EkYEmK6dYkerS5tfNK0fen2F9l0ipECJf09B/w8L936XUDAvNlxBHPGUUEYlWhl/wCRMHMcTJF2nyjT5bmX+wI/2jksqg3Y6KZ7am+06XcX658/A2/XObeRe2c5V0RnKjT+vjF3MyZNcO2VZJTDE2QvIc4kQ5Kn4tioHdho5IjukcGTN8X0Hs6tSw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR6PR09MB889505.eurprd09.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Vi9aemozamFacm51QTZNNVo1SERQNFd0WUVKRHdTY3gzUWtvL1NvZVJYTjFm?=
 =?utf-8?B?VElWVTJnZDVMQnNFa0JLcHhYR24zT1pPSFNUK2ZkQldiMUxZQ0tZKzYvS21J?=
 =?utf-8?B?TUJTRzgrdWhSS2lURHRHQ0MvblhyUmdTWUMwQ2dibkM1MW84WUE1ZHRHMjYy?=
 =?utf-8?B?TXdla093SUZoNmlIcWVHYWQ3SlltTnFZazE2Z1BCSFhoN3F5aTg5TjFWdDJl?=
 =?utf-8?B?RlhwdVZQTmNVUlZvQlJodjhiOVhzOWZMcVZXK2p1d0dFb2ZteHFCV2pqWnVF?=
 =?utf-8?B?YW1ETzNjdEx4cFFrQnlzVUQrVy9vakdKSXBla2YwOXFuTlZjTlJOb3dsdm9G?=
 =?utf-8?B?d21KaytlRmZwZ1M0cGpoOUZHSjkvYm5HVmVVR1g1QU5ILzB1azJWbzlSNmhp?=
 =?utf-8?B?VU9WeWtBdHprTzkrMWllVlNPZWNOQlM3N2piZHF2WGRJOXAzQ3d0bnJZeS9x?=
 =?utf-8?B?YVNlV1dzOFVPVHY3L1hwNTFxYThxK0M1SkRJY0hRZTl6djQ1NldEN25PTlNM?=
 =?utf-8?B?blErRkVsekR3eVB1ZHBiR2llOHVxOUVtZXE4NjVhZUVGVi9CM3hQMW1DL1hq?=
 =?utf-8?B?dlJsNThkQjlPV3J3cUJSOHRMN2pEd3JBMkNOS0wrN0RWZUZsTjYxZGg3RU5O?=
 =?utf-8?B?VERtaXpJV1NkbTVBZXRvKyt5eVVZV1VKUDJQUUVUNHJ6ZE9Na012Z2VlQTY2?=
 =?utf-8?B?bDR2U05heGZwZmRmdkNnaWwxd1plZXlzeDcyaUlyV1hsTGVpd1NIdmJGaWJp?=
 =?utf-8?B?YTRHdXRLUnUvOFBsUkxCT0xnYkRjQVRWU2UwWWg5QnJxZWt5bVdPS1dCUGxr?=
 =?utf-8?B?c24va1VOK2FFeVNiNWpmMXZJVHpTUVl4bm1INFFrbXBvV2JlR2hPakY4YW9K?=
 =?utf-8?B?WFJBT2R0cDNYWUw2TW9lU0phVmxxdzJhQXdORXlvNG0yWXk1MlIwZVVYc1Ax?=
 =?utf-8?B?T1g1V0Y2Tm1jYmRPeGoxbGZ3QW9icTcxZ3F3TVRHYVpRWHE5RCs3Wkk0N1Vn?=
 =?utf-8?B?RWRPMFc3ajFiMCtUOHhvU0FNU3BISmI0dTdnRFh1eFN5YmU0YWs0Z1Vpd0sv?=
 =?utf-8?B?Q3V3bTVjb3FTeTBTeG1lNTk2U2UyMlRSd2Z5THhIa2VXL1E3RDBSYithWFBp?=
 =?utf-8?B?ZzhqcFRETU9lQnBSSFdNbEZFYlVhRUtLRFc4Nlk3VG9kTzkrajRUeGprTlZE?=
 =?utf-8?B?WGw1Qlc3Ykd0QUNaRXdtbnl5R3JOYm9HWnVEcGxVMzVpOUNZS3VudjFnMUhB?=
 =?utf-8?B?R3gzODB1OXFBMERzOUUvajVHWjJXQTI1TGw0RkdjL3VDVitma2hyR0t4Wk1B?=
 =?utf-8?B?K1ZLbWh1ODljb2xweUppSmg2K0NvNElpdjBMUWZMQ2xQVEk5KzZUNG9OQitk?=
 =?utf-8?B?OGFtMGtBcDlzcExaT3lLUTFjamNFQWFNUStWZm5DTEtMQzBrTjJLSUpVeGt5?=
 =?utf-8?B?VDV0a2JMT1U2dVBDdURqOFBXWmc5dnkzdkNHZGZOWFdPTFJOVmt0Q0J3ajlE?=
 =?utf-8?B?dUQwREJZcS95Y0FicHJveExNeWpucVRCUG5Rc2tzcW9aeHlpaHorVkl1WEZK?=
 =?utf-8?B?T2srUkZ5RGFGUUp1V3ZEV1pLUHN2dTB3UStwK2tCMy9PQzVzNi9ZKzdUelVI?=
 =?utf-8?B?Yy9jU0ZoVExxOGR2VklCcnhEbW1EWmVEaG0yOEx2YkFxc1NFYlhoQm9nOWMx?=
 =?utf-8?B?VVVoS0RhVDZmTXZ3MkVFZytka3JyR3ZtUFlZVjZaNXQxV1lndE5nWi9iNXBu?=
 =?utf-8?B?M2h6MTdkM1RuRHBIOUNnVFVuNWQ3Sk9lcUpCYkJObndnSHBZUHJYUTlaYndt?=
 =?utf-8?B?KzRZYSt1elp1T0cvOVlsUmZxR09oUi83NmJGQkMzSVowQkowSzFOZ0V2OER1?=
 =?utf-8?B?OWVIZUc1YlhpVEN3UGJTOHM1R0VRK1lPV1NndUxiTHhOVGZ0SkNIQmw5ZHFR?=
 =?utf-8?B?MHdxUVIxNFBuYitwTVpoR24rYlQ4SmplanpiMGpmV0VYSFJNS2JWZyt1MTA2?=
 =?utf-8?B?cU90MGRSUjNLZzQvMHppbzhUMkFzcmk5bHFrK0c0NEhJd3lINWx3cmhzK2NT?=
 =?utf-8?B?Tmp3MURmSnBwREl2MDJML2dsbStZYVM3SzZkN0owcXF4MDlOemZtZTIvbzNq?=
 =?utf-8?B?dWRMTksrak4yYnF6U2xYVU9ldU9xNExOKzNySE1TeVFrUTY2eHVqdVM3TDBM?=
 =?utf-8?B?dnZaQW9QRGJFRmhCdkVaa3NySzJOVWxSUUd2Sy95eE1BRkFHU1NwelZYQzdU?=
 =?utf-8?B?WXNMZDRLTWZ5cTc4MGlyakM3WWlicXRiV1p1bWZhcm51cXBLNFc0Q29aa0R0?=
 =?utf-8?B?SGF3eW5WTlN4ajA4cUpsbkkrYS9CclFTR0QxcTRDVmRsajFCOXhFQT09?=
X-OriginatorOrg: mobileye.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 514dbe25-54af-4c27-64c5-08df4ee5de04
X-MS-Exchange-CrossTenant-AuthSource: ZR6PR09MB889505.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:28:49.0060
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f85ba13-6953-46a6-9c5b-7599fd80e9aa
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +7L3joonl8W2rqrTr9+y2uyXh8hGHi9ZXBG5FIOU4VjzqjI+MkiarEwIB3wHUK2DQ4RVrd1eE6BhFwIlfes/zQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI9PR09MB877366

On 11/30/26 15:08, sashiko-bot@kernel.org wrote:
> EXTERNAL EMAIL: Do not click any links or open any attachments unless you trust the sender and know the content is safe.
> 
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] perf: arteris_flexnoc: filter 0 status..usermask offsets point
>   to filter 1
> --
> 
> commit 03ed30d92a28fb0df83cc016959b4cc197b0d59f
> Author: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
> 
> perf: Add Arteris FlexNoC packet probe PMU driver
> 
> This commit adds a perf PMU driver and documentation for packet probe
> statistics counters and packet filters in Arteris FlexNoC interconnects.
> 
>> diff --git a/drivers/perf/arteris_flexnoc_pmu.c b/drivers/perf/arteris_flexnoc_pmu.c
>> new file mode 100644
>> index 0000000000000..0d2a3268079ae
>> --- /dev/null
>> +++ b/drivers/perf/arteris_flexnoc_pmu.c
> [ ... ]
>> +/*
>> + * Registers of packet filter 0. The registers of filter N are 0x60 * N
>> + * further, but only filter 0 is used.
>> + * Mind the gap between the OPCODE (0x09c) and STATUS (0x100)
>> + */
>> +#define FLEXNOC_F0_ROUTEIDBASE		0x080
>> +#define FLEXNOC_F0_ROUTEIDMASK		0x084
>> +#define FLEXNOC_F0_ADDRBASE_LOW		0x088
>> +#define FLEXNOC_F0_ADDRBASE_HIGH	0x08c
>> +#define FLEXNOC_F0_WINDOWSIZE		0x090
>> +#define FLEXNOC_F0_SECURITYBASE		0x094
>> +#define FLEXNOC_F0_SECURITYMASK		0x098
>> +#define FLEXNOC_F0_OPCODE		0x09c
>> +#define  FLEXNOC_OPCODE_RD		BIT(0)
>> +#define  FLEXNOC_OPCODE_WR		BIT(1)
>> +#define  FLEXNOC_OPCODE_LOCK		BIT(2)
>> +#define  FLEXNOC_OPCODE_URG		BIT(3)
>> +#define FLEXNOC_F0_STATUS		0x100
>> +#define  FLEXNOC_STATUS_REQ		BIT(0)
>> +#define  FLEXNOC_STATUS_RSP		BIT(1)
>> +#define FLEXNOC_F0_LENGTH		0x104
>> +#define FLEXNOC_F0_URGENCY		0x108
>> +#define FLEXNOC_F0_USERBASE		0x10c
>> +#define FLEXNOC_F0_USERMASK		0x110
>> +#define FLEXNOC_F0_USERBASE_HIGH	0x114
>> +#define FLEXNOC_F0_USERMASK_HIGH	0x118
> 
> [Severity: High]
> Are FLEXNOC_F0_STATUS through FLEXNOC_F0_USERMASK_HIGH at 0x0a0..0x0b8
> rather than 0x100..0x118?
> 

No, they are not. Registers are at exact addresses as defined in the code.

Thanks, Vladimir


