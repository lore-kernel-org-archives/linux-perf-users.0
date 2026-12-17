Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797489292;
	b=jAoI6ZIJoTfmRlLAlezM81oC3fdumzTQ1lRwMCm13+82nvxp5wIt55KdTK7XWjuDVrRZ
	 I4i9A/1ZXDpZ0tlvtRG7NvnNsHSzXWimO6xfEKzLKxqIU8WwL20tnYjYxWFfYbz9n9kAO
	 iZ67jTvS9pPOS029XFPucVpP/JphCRjpGyRGhujf0cVbUTHZGEScl1VZDzJqBcbIYGTk4
	 +ZvBX5/W8vE6PWvMBDtOk6mJ+sezahrzDX72KaeNpOt/aHGLSGl1GdHG75KK/qcvYH559
	 bzU9AROpXMrPWSdRki99u6cMskR0ZtyN4bCU55H6Lczo8oN+KEO2TvC/7s5kKxnsZiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489292;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=9hunbAyZ39QPQXEq6rdzQsNY/AB3aQOdspv2xNTm02s=;
	b=DZxgvhkNKjWPSkC6yKF66J7ctbX85W3qE+hPjbIbzuYqmlQB8n1ok0zWvEY/HHDDem5M
	 FLspxnTPVVNF5lC5jF3wpEfBEXkwbzl2ynXb4DmvLn45tZfKP9WWyVFus4N6RwdmLQpvS
	 VaxIFF+BLCTDUXGCdR4zpKoWMHJdl1Sr3ueest0P5/GBytZ4/H3wL3Oex5LRH5SZ8dbho
	 PcjxxL9pytyVCvfMJRoN5Q4h0xLZ710k0KuCa8L3e0+NA5mQYGNiAAyV1cbkyFYrfn0a8
	 kRh5fCoS2exItgRaBZNXcRbncV1GICcYy3+F7HEyUJ6zAYXJ3QituZJdc4PijyDkYuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TPE9hkBx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7FC7606A320
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 06:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7FC7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TPE9hkBx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797489290; x=1829025290;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=9hunbAyZ39QPQXEq6rdzQsNY/AB3aQOdspv2xNTm02s=;
  b=TPE9hkBxqgaIrklligEZ9FCgv3XXPUthv/gVg0xTgbwgkMUkeao2QHYp
   Oruqy6pYNG3SzCItwKiU3AMwRnWz5CbUx/MQrs/IUUH7u3Rd3/4lESNIS
   z0hSZSjWxUlc/rPsfHkTQkXrdhCl4MQn5YW20LPSgiKBnkxBCSO38kqNj
   fA9gZ4JRw9YElQu0RKJ4d3lTAZhxabs/a2if0b4Syhm4LE0Ubae/Vy9SX
   cwLQdlepySRAMUgWwi7omHBUbCL13isdK9IjjVvgjnNqOoQc09LGjhIgx
   mSRE8TYVnkFL+z4jF7hHHXXVvB65s2E2dr8Mi+/1kRYLg0UfM3y5jQZcI
   g==;
X-CSE-ConnectionGUID: /hPCmIpsQM2QLZShR5Jzwg==
X-CSE-MsgGUID: L+2FSQM+Rla1rjtVOR38Kg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6736136"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6736136"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 22:34:38 -0800
X-CSE-ConnectionGUID: 3uThXXeAQ/OXXsRoIHlDlQ==
X-CSE-MsgGUID: w5yefm0gSH6/gkn8WVUoWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17678789"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 22:34:38 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:34:37 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 22:34:37 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.61) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:34:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cvMqepXSRTKRalLmOf7Xh07SS8B5aPPY6YFhMU90SfBE+5rG27XQl3VyvYJSoLto/7JB7gfDfmJ5PrNMNOut7KpTkNN9d0rW3ZtOIJlixgwUTG+xB5gE0i7q1Eb7TeJhqu7Yj7QaRHBIXPdekLGPzRP725sYGuqqDkWL752+piIUJr5kwyTVBKXrARORl3xPEHAa3z1Sa0Z/W8Ry7xJVhJww0kFjgrvEmK6zlCtrTjRI66Oh1PcCSN/u4eDiW5fvBMhzvfjrBQtbitcyp/XpcVZmkR7BCLHa94JyMzPcEe/u4i2v6hfV+D3Qi1MlN5U0sQZ9dBMqTjTHq4USNLXrPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9hunbAyZ39QPQXEq6rdzQsNY/AB3aQOdspv2xNTm02s=;
 b=t1RtO4dGz6OyRTj1VaJST9idpig5nmGoz9s9W3w+Ogo/ZegwIVIezY72DZm5RMLojEmLZtDnWPVJmZR64l3P9b0M8SjzVZzsFtItbWQ/LFojvb+Zw9QGXm8CZXtONOheQftijH2FiROtt2E1dvvewxGOHEEFVtHvDhQxse11jgMTBxMdXGd9zqca5QVTAkl/tmLXf/rV8KpF78jvhPbbuI+rHfLcvkS72/niUvLfEsd+tr0TLm9O9SJhDVglZ0c5DgGTvfXTO3zrfzyEPeVQ2NwVxI23oQvulQxlTHJj2+lMMCDMj+r/m5WL3zNo/94BOnysvPanpQqQ4B96N3oAZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by LV8PR11MB8697.namprd11.prod.outlook.com (2603:10b6:408:1fe::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 06:34:30 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 06:34:30 +0000
Message-ID: <fd609e3b-e63f-438a-bb23-d4f51ec387ec@intel.com>
Date: Thu, 17 Dec 2026 08:34:26 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V2 01/14] irq_work: Re-raise pending irq_work after system
 resume
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-perf-users@vger.kernel.org>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-2-adrian.hunter@intel.com>
 <sashiko-outbox-273623@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <sashiko-outbox-273623@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU7P194CA0011.EURP194.PROD.OUTLOOK.COM
 (2603:10a6:10:553::17) To IA1PR11MB7198.namprd11.prod.outlook.com
 (2603:10b6:208:419::15)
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|LV8PR11MB8697:EE_
X-MS-Office365-Filtering-Correlation-Id: 61168664-6533-4aeb-73f1-08df5c07cdec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|10067099003|261021121427099003|261022115727099003|261102123227099003|261009223027099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|5023799004|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: lm8zNzPbo5LL4mz57D4jysX7cba1M1fkutFN4ih9jbDmfTA88XXFXT3Qp00ngPL/VwQ63mI+Q8HOHV4y67mjCLDjyrT97anThHshLymd19O3/vOtJhSh6OGlFMv9PDJU7d663bgvywA8987v5SqzPTS8V7jkdclTzbmCY7CFEy5PLkujmX8WYwuWb9uddm/zvwFUC23Ihp9jeqz44wUeTGm9Vk/GWQEZiZA03bwf+GPdx+nEaBMBU+m63J4ul2yDMEX3jkIFSTZTZ3b4ZVI0jgL6FSZ1nDDBGQIKx7xppTdZ7f96sSmp1OdvCqQ6WkpaQcJ3Bs2ZfVKNqq5mBZZP1vmvL+xTvjmd1huZuq2XApxBcLgRDLzxXsKRvvJ3crXO1oM5nwxhnDPDpaS2cYDW39+6NIS3Ed6qk21iVF4HYvEbIToXZEoJD1kqQsu/pJg/ri7hqF8XFJNct+WqJcFaNO3GrqsdXx0EjXo3+vtZlrb68HZKloxYnXyaato06g7u5dz45OkQ0p6dgcbhP2uYZLRF1U/QtlNMD4mU8Ru5Wj4fGhZ3vFRUWarINXDO+HXtuOfnUdE1eypjDx/EPgokqooTEHRVEuq3XylUz56Ge6JHr1GbvRMKr6ESKLjBrGgR6nT85jCBdqWmeHOOdsUFwDqBX8J8kHrvsAPnbpGEiD4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261022115727099003)(261102123227099003)(261009223027099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(5023799004)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OVdlL01DU3JCRDZNRXRhQTNMMzR2K0p3ak1YOGZHcjVmWlpOaGVDWThxU0Jw?=
 =?utf-8?B?dVp1bWJGY296S05DUGU4bGxVc0x4L1JsMy8xWG1CTjdnNlNYZTZPZldETm85?=
 =?utf-8?B?SkVzR0MwV2gza3RxMFVrNFcrQ0NBR2pIWWxDK3F6eWM3NEdrcnVSWHV0a3BI?=
 =?utf-8?B?VTZlQjUzQXB1UHVmMkNHWTlvb1N0Y0VRYkR2eHJ0RytwWitxYnIwb3pqMDlM?=
 =?utf-8?B?cFA5RWphdWQ5WWI3SnBTdjAxRTVpQ1J0WUlSbmlOMGpuWmF3RlFSRFEveVVT?=
 =?utf-8?B?MFFrMGxoblNrSzVhbGI1Y2JtYVpVOGFQOHU0SW5ndVJkVE8yR2FVcEJyVHQr?=
 =?utf-8?B?YmMraFFQd1RLcGdaemVjS3hFMitEMkZXQ1NoWURkUUN6TkhtNEE3bXF1STR4?=
 =?utf-8?B?TlBBY3Bsc2lKVDdDd0tpVjNTNzluVTJFc09FTDRCQlFUSVVXL3Flb2FGNkNH?=
 =?utf-8?B?RkJOaXNZcGRyV0JuMi9Cd3BXN2xxT3NmTGFPNzRqd3VudjhzU3ZPWk4vWk4x?=
 =?utf-8?B?SStZQTFiRktTUnpQTGZ6SXZHam5WK1ZqdEx0OU9vSFArWGRmY3gwazV0alFW?=
 =?utf-8?B?RWt5N29GREdHKzhhVDRDU0daR2s0TGFsOWhkUlJpbmlsSVJXbHlJakN6cEVk?=
 =?utf-8?B?OFhMY2o0UmVXWGViZUwyM3lKaGRTUnMwby9UTkh4T0FnTm9ydUp0Z2lhV2Fi?=
 =?utf-8?B?cHhVWGxjRHFBSUxJZ0lUNGswUHZ6K2xQTHQ1Y3ZIY2prd1hady81NlZ5WmJT?=
 =?utf-8?B?ZER3NXA4cUlibmJxMkdCTmtpUWwrZXdMSEczdnIrTGFJQW5QM1ZEV3lCZ1Ny?=
 =?utf-8?B?cG82OVBVcDEyR3d5Q1BzREx5N2JOQlZzSlhVa3UzT2JRSzFBcDFmMGxnUzYy?=
 =?utf-8?B?MmdhL2VZWDBQK25na3Jxb3crQ1RSWTRhY2JCNzQrZytHNnQ2Vzk0WVVuREFt?=
 =?utf-8?B?cVNXRkVkMTc4UFZKK0R3cVZJVlA2R0xud1BFM051NDlNZXZ0L250NEw3Yzlj?=
 =?utf-8?B?cUwwV25DYzNtNm9YM1F1TCs2YUo2NXRNZEZGUzA2R041RHVzVkl6b2M5cW1v?=
 =?utf-8?B?YmhRWnkwN2pnS1oyYncrODRIQWswTG12R1ZDK2ZCM3R0VXZ3SmxneEVSK3M0?=
 =?utf-8?B?SXVJSmpiV3NQVzJJNUxDWmwvM1UvVEdST05FdDMzZkxXWTd1MEsvamN0TVNp?=
 =?utf-8?B?MTJIYVNIWXNHZ0lSTVVKZm5TY2Zzd1ZhUXFDbmZ0Q0xYUk84ZCtZMTJ0MVJJ?=
 =?utf-8?B?WEpMQjJJVWNrYWRzWHZnOHpseEN5WmtXY1p4WVJ6aERTUjF2UjhjSW9qK3JI?=
 =?utf-8?B?MEZxYU5HTGxLdnYvdlpMODNhc1JkSmJYSVFwMlZ4R1B4WkpJVzQ1T2l2UGdN?=
 =?utf-8?B?U081RVlPYzZ6MC8vRDlCQzBxZVVCSU1ybnBGMlIvbkdQc3VXcThXcS9UeDRr?=
 =?utf-8?B?R3Q4ZUYwRlRDN3pFWW81bFR3YlFadXFBc2JFeE0razYyWGsvZGZNenpFVGU1?=
 =?utf-8?B?OUFuQTgxYjdVNktmN3N6QzhWR1poTmY3b2h0bTdrQmpxMkN6OER1L3IzMkp2?=
 =?utf-8?B?UlBzSUdaNDhDMjN3MWRNVUdPNm04QzNvRnRNMkNwNlJjRGxJRWNkK0JNcVVE?=
 =?utf-8?B?bUNtNlA1eS9oTGxnaUlaU21qbEFocVp1LzZZYmNrZGVvZTUyVkN0N3o1Zm9R?=
 =?utf-8?B?ZFZDMkRFNC9WYldwRlZxdW9aUnZoSmgxT2pTdCtRZ21uMDlnQ01lL0l0OFBw?=
 =?utf-8?B?SDA5TU9tSVlsWDFmWjdjSjRPQStHeGMzN1FrTGRPaFlCUXltTk81cjg3U1hB?=
 =?utf-8?B?SEdjVUR3QWRvL29LdHg1OFp3a29xVVcrWVh6dFNqVnF0VGpHUkVvSU42R09o?=
 =?utf-8?B?N3BmUjZ6Z29JclNSWllFYlU1bEx0TDBldTdRUk5YdmlTNU5tMGtUTkxZakhW?=
 =?utf-8?B?a2Rhb1U5a1B1T0JYaUNOb0RGZUQ4dFZXdVpadDJYM0JJL20vVm5XaWx1bS9l?=
 =?utf-8?B?ZHlUVkZJRmhxWE1JQmFEMGRnVTd0UlNDWVhFdnBuL1lHQ0hJTnVSaUdFMmRn?=
 =?utf-8?B?R21OT1RiRENwc24ydHBlRnpiVlBIVi95N1BuS2RLd3ZNdmVXSHlZemZPY08w?=
 =?utf-8?B?ZlVuY2NSU1RlcnNnU3NPYXY3L3NpT2JLNUJNeTFWaXJSVkZ5dTdyT25EbWxT?=
 =?utf-8?B?RFF2U0NDNFF4VS9VcW9ENWJaSjUwdWhMOWdxaHorSXR0U085a1dacmxzdlFi?=
 =?utf-8?B?dGhVTHVXTERnNXhZc3FWajRWYTBEdFBMV3BEdlFBSmc0ZytmZG1wVEZZeS9a?=
 =?utf-8?B?d3BDUExMTWV2V2o3dCt1WEZrRWJwTk9XUURuYll0YVB4bWFrVnE0ekpoRHhI?=
 =?utf-8?Q?dO7MwVYJedoOGo3I=3D?=
X-Exchange-RoutingPolicyChecked: LMRTsWmsiBnklFmwGW/ADQjtmlifzCgdZVALwonwMj1+H46xCK3T1DNlQIpW4mJzjaURufbGiyYeImv8aO3/zQyIyjS0vI8SZmc8KK4/OCHvlUa7shjrVPaHlRpVrQRN5ZjW6UeH92kYJu7hgWCkSd/C12ab/PSFrkLn4lH3rhXU5FQpSGtifQGRIbyVnsuOcaFhUQ4tUXNwR9d+nhvpGmAdK0EIeLs47+C84SxcsRL2JWyH1uJvOe4VXwtj7T9Fv9LnHZG76uFSJ7WZMe2tYPSVGfiZIEjwyhsINUixmVGTE3Yu99E4wPnmOl5oxvls7mI3abR5US7GqiG0wpZK4g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 61168664-6533-4aeb-73f1-08df5c07cdec
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:34:30.2034
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vSG8d9EY5iHWYJsOnYMgi2MRCdsc0ZlULzWp/Dya+qpdPxMYQjFkCrJSFrServGUsyCUSWe7/hxR2l6A8Xb1Xw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8697
X-OriginatorOrg: intel.com

On 16/12/2026 19:57, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] irq_work: irq_work_resend() is a no-op on ipi-mux platforms
> - [Medium] irq_work: irq_work_resend() is a no-op on LoongArch KVM
>   guests
> --
> 
> commit 6a6f1e6d4589ddfb5fec034ed7e39abb647e4dfc
> Author: Adrian Hunter <adrian.hunter@intel.com>
> 
> irq_work: Re-raise pending irq_work after system resume
> 
> This commit adds irq_work_resend() to re-raise a pending irq_work
> self-interrupt if raised_list is non-empty, and calls it from
> syscore_resume() and the syscore_suspend() error path.
> 
>> diff --git a/kernel/irq_work.c b/kernel/irq_work.c
>> index 0969f62d94c71..f25d9a5771cff 100644
>> --- a/kernel/irq_work.c
>> +++ b/kernel/irq_work.c
>> @@ -274,6 +274,18 @@ void irq_work_run_cpu(unsigned int cpu)
>>  	irq_work_run_list(per_cpu_ptr(&lazy_list, cpu));
>>  }
>>  
>> +/*
>> + * Raise the self-interrupt again if irq_work is queued, because it may have
>> + * been lost across system suspend.
>> + */
>> +void irq_work_resend(void)
>> +{
>> +	lockdep_assert_preemption_disabled();
>> +
>> +	if (!llist_empty(this_cpu_ptr(&raised_list)))
>> +		arch_irq_work_raise();
>> +}
> > [Severity: Medium]
> Does calling arch_irq_work_raise() actually re-send the hardware IPI on
> ipi-mux platforms?
>
> On SMP RISC-V and ARM64 Apple Silicon, arch_irq_work_raise() routes
> IPI_IRQ_WORK through ipi_mux_send_mask(), which suppresses the hardware
> IPI when the software pending bit is already set in per-CPU RAM:

[...]

> When irq_work_queue() raised the IPI before suspend with IRQs disabled,
> ibit remained set in icpu->bits while the hardware pending IPI was lost.
> On resume, !(pending & ibit) is false, so ipi_mux_send() is skipped and
> callers in irq_work_sync() still spin forever.

The observation is correct, but it is not caused by this patch and
cannot be fixed in it, so I do not plan to change this patch.

AI Overview:

ipi-mux keeps its own pending bit in memory for each virtual IPI, and
sends the hardware IPI only when that bit goes from 0 to 1.  If the
hardware IPI is lost across suspend, the bit stays set, so re-raising
does nothing.  Without this patch nothing re-raises at all, so ipi-mux
platforms are no worse off.  They just do not benefit.

Two things limit the importance:

 - Only RISC-V is affected.  Apple Silicon, the other ipi-mux user,
   cannot reach syscore suspend.

 - The irq_work is delayed, not stuck forever.  Any other IPI sent to
   that CPU, for example a reschedule IPI once the other CPUs are back
   online, runs it too.  It stays stuck only if no other IPI ever
   arrives, for example with only one CPU online.

The place to fix it is ipi-mux: re-send the hardware IPI on resume if a
virtual IPI is still pending.  That would be a separate patch, and it
needs testing on RISC-V.

AI Analysis:

Mechanism:

  irq_work_resend()
    arch_irq_work_raise()
      send_ipi_single(smp_processor_id(), IPI_IRQ_WORK)
        __ipi_send_mask()
          ipi_mux_send_mask()
            pending = atomic_fetch_or_release(ibit, &icpu->bits);
            if (!(pending & ibit) && (atomic_read(&icpu->enable) & ibit))
                    ipi_mux_send(cpu);

  The bit is still set from the original raise, so the parent IPI is
  not sent.

Not a regression:

  Before the patch, raised_list is non-empty after resume and nothing
  calls arch_irq_work_raise().  With the patch, it is called and has no
  effect.  The end state is the same.

Why it is a delay, not a hang:

  ipi_mux_process() handles every enabled pending bit, not only the one
  that caused the parent IPI:

            en = atomic_read(&icpu->enable);
            ipis = atomic_fetch_andnot(en, &icpu->bits) & en;
            for_each_set_bit(hwirq, &ipis, BITS_PER_TYPE(int))
                    generic_handle_domain_irq(ipi_mux_domain, hwirq);

  So a parent IPI raised for any other virtual IPI (IPI_RESCHEDULE,
  IPI_CALL_FUNC, ...) also delivers IPI_IRQ_WORK, and irq_work_run()
  empties raised_list.  It stays stuck only on an SMP kernel where no
  other CPU sends that CPU an IPI.  A !SMP RISC-V kernel is not
  affected: arch_irq_work_has_interrupt() is false there, so the tick
  processes raised_list.

Apple Silicon (irq-apple-aic) cannot reach syscore suspend:

  - Suspend-to-RAM: the only suspend_set_ops() for arm64 is in the PSCI
    driver, and the Apple device trees do not use PSCI.  That leaves
    s2idle, where suspend_enter() calls s2idle_loop() and jumps to
    Platform_wake before arch_suspend_disable_irqs() and
    syscore_suspend().

  - Hibernation: every Apple device tree uses
    enable-method = "spin-table", which has no cpu_die, so
    op_cpu_disable() returns -EOPNOTSUPP and
    pm_sleep_disable_secondary_cpus() fails before syscore_suspend().

  - Kexec jump: ARCH_SUPPORTS_KEXEC_JUMP is selected only by x86 and
    sh.

RISC-V (SBI IPI, CLINT, ACLINT SSWI and IMSIC all use ipi-mux):

  - Hibernation: create_image() takes the snapshot after
    local_irq_disable() and syscore_suspend().  irq_work queued in that
    window, for example by a perf event on power:suspend_resume as in
    the commit message, is in the image with raised_list non-empty and
    the mux bit set.  The pending hardware IPI is not part of the image,
    and suspend_save_csrs() / suspend_restore_csrs() do not handle SIP,
    so after restore the parent IPI is gone.

  - Suspend-to-RAM via SBI SUSP: Linux does not save or restore SIP
    (see the comment in suspend_save_csrs()) or the IMSIC pending bit.
    Whether the pending IPI survives depends on firmware and hardware.
    Firmware behaviour was not checked.

Possible fix, untested:

  A syscore resume callback in kernel/irq/ipi-mux.c:

            if (atomic_read(&icpu->bits) & atomic_read(&icpu->enable))
                    ipi_mux_send(smp_processor_id());

  That would cover every virtual IPI type, not only irq_work.


> [Severity: Medium]
> Will arch_irq_work_raise() re-inject the self-IPI in LoongArch KVM
> guests?
>
> When KVM_FEATURE_IPI is enabled, arch_irq_work_raise() dispatches to
> pv_send_ipi_single(), which skips the hypercall if info->message is
> already non-zero:

[...]

> Because info->message retains BIT(ACTION_IRQ_WORK) across suspend after
> the pending INT_SWI0 interrupt is lost, irq_work_resend() returns early
> without issuing kvm_hypercall3().  Since arch_irq_work_has_interrupt()
> is true, irq_work_tick() skips raised_list and irq_work_sync() hangs.

As with ipi-mux above, the observation is correct, but it is not caused
by this patch and cannot be fixed in it, so I do not plan to change
this patch.

AI Overview:

The LoongArch paravirt IPI code keeps a per-CPU word of pending IPI
actions in memory, and makes the hypercall that raises the interrupt
only if that word was zero.  If the interrupt is lost across suspend,
the word stays non-zero, so re-raising does nothing.  Without this
patch nothing re-raises at all, so nothing is made worse.

What matters for the importance:

 - It affects only LoongArch KVM guests that use paravirt IPIs.  The
   certain case is a guest resuming from hibernation, with irq_work
   queued in the short interrupts-off window before the image was
   taken.

 - It is not really an irq_work problem.  Once the word is stuck, every
   paravirt IPI to that CPU is dropped, not only the irq_work one, and
   nothing clears it.  That is more serious than a stuck irq_work.

The place to fix it is the LoongArch paravirt IPI code: raise the
interrupt again on resume if the word is non-zero.  That would be a
separate patch, and it needs testing on LoongArch.

AI Analysis:

Mechanism:

  irq_work_resend()
    arch_irq_work_raise()
      mp_ops.send_ipi_single(smp_processor_id(), ACTION_IRQ_WORK)
        pv_send_ipi_single()
            old = atomic_fetch_or(BIT(action), &info->message);
            if (old)
                    return;
            min = cpu_logical_map(cpu);
            kvm_hypercall3(KVM_HCALL_FUNC_IPI, 1, 0, min);

  The word is cleared only by the handler:

  pv_ipi_interrupt()
            action = atomic_xchg(&info->message, 0);

  BIT(ACTION_IRQ_WORK) is still set from the original raise, so the
  hypercall is skipped.

Not a regression:

  Before the patch, raised_list is non-empty after resume and nothing
  calls arch_irq_work_raise().  With the patch, it is called and has no
  effect.  The end state is the same.

All paravirt IPIs to that CPU are blocked:

  The test is on the whole word, not on the bit for the action being
  sent, and pv_send_ipi_mask() does the same:

            old = atomic_fetch_or(action, &info->message);
            if (old)
                    continue;

  With BIT(ACTION_IRQ_WORK) stuck, ACTION_RESCHEDULE,
  ACTION_CALL_FUNCTION and ACTION_CLEAR_VECTOR sent to that CPU set
  their bit and skip the hypercall.  No later paravirt IPI makes the
  hypercall, so the word is never cleared.  Only ACTION_BOOT_CPU is
  not affected, because it goes through the native ops.

When irq_work itself hangs:

  arch_irq_work_has_interrupt() on LoongArch is

            IS_ENABLED(CONFIG_SMP) && cpu_opt(LOONGARCH_CPU_CSRIPI)

  and CSRIPI comes from the IOCSR feature register, which the VMM
  emulates for a guest.  With CSRIPI, irq_work_tick() skips raised_list
  and irq_work_sync() spins, as described.  Without it, the tick
  processes raised_list, but paravirt IPIs to that CPU stay blocked.

Reachability:

  - Hibernation: create_image() takes the snapshot after
    local_irq_disable() and syscore_suspend().  irq_work queued in that
    window, for example by a perf event on power:suspend_resume as in
    the commit message, is in the image with BIT(ACTION_IRQ_WORK) set
    in message.  The pending SWI0 is in CSR.ESTAT, which is not part
    of the image: save_processor_state() / restore_processor_state()
    handle CRMD, PRMD, EUEN and ECFG, not ESTAT.  After restore the
    interrupt is gone and the word is still set.

  - Suspend-to-RAM: loongarch_common_suspend() /
    loongarch_common_resume() do not save or restore ESTAT either.
    Whether a guest is offered ACPI S3, and whether the pending SWI0
    survives it, depends on the VMM.  That was not checked.

  - Kexec jump: ARCH_SUPPORTS_KEXEC_JUMP is selected only by x86 and
    sh.

  - Native LoongArch IPIs are not affected: loongson_send_ipi_single()
    always writes LOONGARCH_IOCSR_IPI_SEND, with no software check, so
    the re-raise works there.

Possible fix, untested:

  On resume, in arch/loongarch/kernel/paravirt.c, raise SWI0 again for
  the current CPU if its message word is non-zero:

            if (atomic_read(&info->message))
                    kvm_hypercall3(KVM_HCALL_FUNC_IPI, 1, 0,
                                   cpu_logical_map(smp_processor_id()));

  That would cover every paravirt IPI action, not only irq_work.

