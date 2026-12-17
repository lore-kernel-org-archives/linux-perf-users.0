Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797510510;
	b=SDPmD+RGQERy/Ip00TXsLPqjmOeWssyEsbfn+Fg8AnwECgpuUjhv/xfm0JHiRmzch/eV
	 AchUZmFbItAfPnN5qDFF8MhFh+fzCd9qlR4+GnucazlCInY2CBzSteUFqTj1of/lufE+d
	 9jKh1eJqHYHWjyYqD7G9NyBHIzWgNyJzV4yOOg4fCWoIC6pxyscAJzDXqfWiiSujRxy99
	 FVcqfwpn+J3Oj+gRDsdXqaRoggWI4D2MBoKSfJUgQ8qrvl6NGWe1uS+oZm6JDGMC4Mu3v
	 +jMG99cKPrdNFgwJ/PK1WnB8U2MODovRjDZ/N0UQjTfFuToNi2uNfhadB+NTW8oi+Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510510;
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
	bh=cuWWGGyWB3dOXhNWg/rjLKrBL0d9uyUixgwzuhzdE9M=;
	b=CFJQGpU+mg9MX6dzeX56hMl+MlSQlr5XF0UnF5x7TaqkEsLmmKkSxo2bElpB9JgAuv2M
	 k1/mqnrKS4Jy+Rs+5ChFmWP4nZ2bwhYDV/rqL6MEsi9lFpnstOpRcvlJMNJ01toSt0nt6
	 j49zz2mtm2MN5QLeiymicGRGk2UrgKbkHb6/uLWZIs9lW1iOeKY/dbwELC3NGFxJ4lfGY
	 /oOWzdFvGspOupBNV0QWk8lnDHn+AlExvJU44mc7iyOpupUPsIi9eEnyK2orsyFTv2cEo
	 y4Zf3OyyvHILuKuwhxTeXbgFWkd9dZnAmyQtKoQ0IAbYSk9RmpDWKVQd721uI/0ZW8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ba6eaolC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.12
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FB4606A323
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 12:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FB4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ba6eaolC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797510509; x=1829046509;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=cuWWGGyWB3dOXhNWg/rjLKrBL0d9uyUixgwzuhzdE9M=;
  b=Ba6eaolC299PRaFSEDD4odikj611/6oNc6J+4+guNPW6EcXSI447PuQi
   1lBIrHySspOGYsAeVRUuFHXTcmrZbFE3vanrqhEYrn1aWdzg5EOeMMr0N
   8VS3usJW7aWDRpKTiUMyqTUc2IL0IrqEFKERXeLSrSL0NJ2suaKGy5fsi
   3dc+Q1Wb+av2NbxyRHYAuYQFR+TwWhG9BOPnt7bBlHcszSPPOa9MPf1tb
   C10JT/abdCSxc5kh9SBwoO/Z46m4qPe1oeSomFF5nmWsJd6jzLKryoPqA
   vGHL55LTxDRW4rDzXWYgWQwt8Tt8soyRc/scbAqIxI3YmYl+DiYMONwtw
   w==;
X-CSE-ConnectionGUID: cGcwHTRlRYS6K78tjQSjGw==
X-CSE-MsgGUID: uGbFpXGNT2CLCM7KUCEybQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6535619"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6535619"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:28:28 -0800
X-CSE-ConnectionGUID: WJ+8tzRcSnGnkbRPxo4WUQ==
X-CSE-MsgGUID: jvpg4xPjSmC4di0TzorTTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17897499"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 04:28:29 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:28:28 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 04:28:28 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.20) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 04:28:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LlJ08ubVICcsHlz7cN+u3gDbdinjkopUpJ59Of1Dz8we0GGXwI1QJKAo5JMOfNjOOIbvDYve0L1qKXWrJU+Qzv5B3xhZmsDv77wY3WhMTXGY/RQYVtRl+tRbDF1tc/EIyOPRUi1c10FZpY7HgptE73admrj48NnMQLJbJVFUrlMtUchYZvJm466Xcmbg4bhzfY3AzYP/6f0pIARI5QLpMjDMahYqos1FoHobqkic45o3tQrlXJ+4azE0dqxWBCAOVt/8xLphsoa/zQM0MAZrz5a8jXnNgRPmdYdkKRCDqeFSbfMo4ti42hi6nIP+czNbMwhAq7QHm8eCnko8Kzi8ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cuWWGGyWB3dOXhNWg/rjLKrBL0d9uyUixgwzuhzdE9M=;
 b=UD3RY8pjYsXWF8vwvkFOV5Vq+w2gpcfATshP3jTFCnZgqzRGTGUdXjbvF4bM1BY++gk/s1tv/5crVRUYiplB1+qOZ+QJL94DdFUa+wLuBfVRc8tcCxbqvYvtGju5UWblblJan2YcMGJGcPSOtDL4gwvb4Kx0BjdTPzWMZdXWGfp5nT0fbAHSkP/ipZn2NXcAwqJxODtQbHkds2zwUeRQmYt7XdN8QfHchlHgYjbN9WSjf1UQ3MCnMjlIaRodTYczNrmgwTKfxk+icsUlYDJU5+hZywnK/SGkwikcWnmUQRtwDqXjve0rMGSISxWDI5FfNynFePpBEmXYEpCG1HbgNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by DM3PR11MB8758.namprd11.prod.outlook.com (2603:10b6:0:47::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 12:28:24 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 12:28:20 +0000
Message-ID: <071fef89-4523-4cb4-a3d1-f6246724b6e2@intel.com>
Date: Thu, 17 Dec 2026 14:28:17 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V2 14/14] perf/core: Stop task events at reboot
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-perf-users@vger.kernel.org>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-15-adrian.hunter@intel.com>
 <sashiko-outbox-273639@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <sashiko-outbox-273639@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0143.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::8) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|DM3PR11MB8758:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f6fee05-bb5f-49cc-b859-08df5c393c3f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261028144727099003|261021121427099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261021123027099003|261009223027099003|6133799003|4143699003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: 5w6xj347A0+5EvWbnn3SIUWbc//9vvmDRAxqNtBNDnv66BcmZQJeDLoQjwdKgo04Ln2j9fcsR+dAD2XAsgnxvk9n0gFfdkkAlpw50NMqVt8L0Ed6Vk1rji+kkYsgQYgHp80ceAdEyovEnPYribhVMOPL8FSvgGItxS1u/i7fYF34NbdzjrqvwytwUjMCzwe8iifbraKqU5QzbNIqPKu4I1RwiRt42qsj3eFBiHsdN2Ch6gTbyVJs2U0172i9E0LBCgyO9buk/SfuELaYgW/Bq1xcoNQxaDfyHq901gvSCCY67CkUFc1XTuMQVMZglBjbw5uDFlxO2hnUSIQovjHL7LbON1Ziu1u8yiYz11e4tOgAlIRNCj/fyKJYpQxwjXveXbOxnV8MLCn5lAzvxsc2/2VRmjI6E4Jw3MtMOG+5JuyMhMV3XsJ19LPs9Y9MWESiV5/pGVFQ7bmPLOHIP6q+z35Qa24WmC8OVjXipTsdfLZYxTCeYfsEPayQhHZPX+kdJM9yaHhjLBipIM/rCA801yTJDhLwBN6iLcfiZK2MXyZyJCh8qfvRmyzW8GMY19WlGsqUY0Rexs1zcOVUp3sW3CMaF5zFppOzM/52Y3y4QqUlG/ZJPJmZbaYeEEy+wBN6e/uvr/bo6WzJvU91dQV3yIG+CXxkGw1hylCxPzBKIm8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261028144727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021123027099003)(261009223027099003)(6133799003)(4143699003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dVpaZG1VMWpnTGw0amRWejJmRW5WVENzaENhLzM2N2ZLWHk5Mk8vZFc3ZWt0?=
 =?utf-8?B?S2tHRUs3M0l3VHovRlhGdWxVM25oeUJvaVVQVGRtMGR0TUhFRHRLMkhVTmhq?=
 =?utf-8?B?UUZoTm9FZWp4RTM5WDRnT1p1V2hXbTR6UVR5RjFielZMczZtR3F4N1pDV2Jl?=
 =?utf-8?B?RUVYeCtTdExJelVUcVF1VjhXT2MxRWp1VWNkQ3M1S0JxTVZxUGRIbEQzSXlL?=
 =?utf-8?B?U2RPcEVrNjBtVHZZS1ViVEYyWGFPVFdvQkdnUjh5c0xNS1E5RFJ5djY0WlJ0?=
 =?utf-8?B?R3dIU1VmY1lBWDI0THZVSTNvZ2lyVjFQWC9ncFZSek1RMEg2OW5LMDRmRHFq?=
 =?utf-8?B?YVlrYWwvOVlSd2cvak1FbGpwM1l3eUlWMTFrNWhIMGV2R0ZMVUltYm1tK3hB?=
 =?utf-8?B?UTZFeTh5b1EyWFlnUzhMNG9VSXNyYTZURjZjc0JzRnU2QjNwVEtjZEI1dnhC?=
 =?utf-8?B?bHdUSHd2SEI3RU53QXI0WmlEYVQrUzhxOTFlZ1h0Vi8rSGNBMjZGd3FHcU5P?=
 =?utf-8?B?akt3VWphMEJaZWwxbG1RVzZCNWlRdkU5bVFjdkhualA5OGRpQnpvRHFXa1ZC?=
 =?utf-8?B?VXQ5clRyWHFNZEJaZjVKVGJ4N0Z6UCt6RVpHb1RKcGpRMFk2ODhTUkxLUVR4?=
 =?utf-8?B?dFI0eFN6dFhGZmZWV1ZKUzBDbnRlc3FoU1A2UWowU0tITTVlbTlEbER5ZnZM?=
 =?utf-8?B?L0UzYmNYWFJiemVGbGRsV2tTUDJCTXRVb0l4ZTNiSHdxOGNJU09ScWE2K1cr?=
 =?utf-8?B?cTJqU2tkZ0s4L0lRcndGaDd2TWg0TFkxMldPNkV1RDJaN0tUME5KOVhIbDAw?=
 =?utf-8?B?ZVdLaW4wbk94bWpJQ3d2M1JKRjY1bnFZTWpndEJRZ3U5WkdQeXBTamJGNm01?=
 =?utf-8?B?STVpcjVRQnVjYkpSaVZOdVBQdFZkTzlQME15M0QwOGZVTmM0UTZjUXRYVk1L?=
 =?utf-8?B?NHNXYldLU2xjZW1uOEw0NjNtMWFYek4yU1FIZkhiMGRlaGw0dUdnVjc2VU8w?=
 =?utf-8?B?SEx6d0p1Rmt5Vkk5cGIzMXd5RkRRUUo0UjFMMGxTNENyVDRjc2NSZTJOeVZj?=
 =?utf-8?B?WFVaS0tjY0NvbitOWlFkc2hxb01oRGtPb0VkTUFBckFEODdZaysrWkZWZ0Zm?=
 =?utf-8?B?bVBQTy9DYkRoaXdhVFVlZTZhWmxJZjZnMzdVbzdpMWMraEE1a1ROSWNydUFu?=
 =?utf-8?B?cW9vREZna1NGR09hNlhLcTNkZndoMUdBYTAxVnhpMGthVmg1R2NHbkNNOUMy?=
 =?utf-8?B?ZEtrNitwZklHTUhSUHpYOUUyZXFaTHdFSnM4YWplaThPUGd1WXlkOVpHK29X?=
 =?utf-8?B?WktVTlBtUWJhRDB6Y3ZITUNlcStBZnFyUlZVdk9PWXFWRXEyS3pUSy9LZm9s?=
 =?utf-8?B?bEY1QVNWSm1uUlRtajd4N0pyckpsUGg5dHI2OUpHRmM3MExlMy8weVhYeUdJ?=
 =?utf-8?B?cTBDdEhheUdVUXU4Y2M3MlZzZG9xZDVJcWFycVJBY1FBdjFYRzZvTEtwWVJw?=
 =?utf-8?B?MVlnNkFySWlDcWdCRUtuUXFUbWh4WEZROHc2Z0NYcjRSWFNQaWtLL29jNmxV?=
 =?utf-8?B?TTdJWmpiWkZ1ZG9hSlE1QzJWVGJ6VXF3cUZLb2h2QWVlR2RVa1JtTEVmTXAw?=
 =?utf-8?B?ME5yVkMxV0ZYYjhCY1p5T2kwNUw1UHRUVDN6eEkzU3hmRnF1SXNHSllMQjl6?=
 =?utf-8?B?dnhVOXJ2OWJWNjd5TTZpTEVLTTY5Mkx1ZXJtMVNXL3EzSFRDYzhScDgzRHU5?=
 =?utf-8?B?djQ4R3JZcEhkbG1wVTM1dHZsL21USThQRExodCtYaXdqWGtudzVrZnVmYVBn?=
 =?utf-8?B?UU1FYmRyU25KeWR4VGU0bGhnNFJmK3g0QUxCcTNXa2FTV2pxYVpEVmdINHZo?=
 =?utf-8?B?dVFKQThJbjlvYmpFWFFwME5Fd1dZMWE2Sm55UXAwb3JsdEZ2RlhvRHVBcGs2?=
 =?utf-8?B?SDV2aEtwWDEyZTJLN2M0T2RNQ3JlRjRhdnEzTXJ1Ly9oV25tWGozeUE4Ti9Q?=
 =?utf-8?B?RFhxUHppUHpjeWpQNUl1M240VXZLVjI4b0VKMmlvNWdLQXFiMEFCTXEzbk9r?=
 =?utf-8?B?dklKa0hsWVd2eDlPODFLUlBMdVdqaU5HYUcvUkcveVlVRnROSjNTYzgzdjh0?=
 =?utf-8?B?aW15YThneDMwM2JNcXkra241QmtLSnByTTBvNmtVNW5hUVdWZ044V2ZnZlY1?=
 =?utf-8?B?TUg1dThaSHJBcTQ1dVk0RnNTNkJrUG9rbHc3MnlRVU9hOTg5WUtyVmpNSzg5?=
 =?utf-8?B?U29BV29vN1hhVW1LK1p1cTZkc2pPcDl6VysyUVY2QklaWno4NWpYNzBYenFR?=
 =?utf-8?B?NVlCeGpxSy91VjFzQkp2Qmd1b0lueFM0YWxwQzduSmhveCt6blpZTmhmMjl0?=
 =?utf-8?Q?2LicRUSDCBq7N8Zo=3D?=
X-Exchange-RoutingPolicyChecked: JBQMGzjOrqMN24vOhshu6jVGY4/6EUo4UxBd+0FtjPxNe+8xi9C1C/gcwZwvgzhlrNCmu+uwPDvu034OcdUCosiabJb8K8+L9bZirXD9M/dqyHtfSTMXizuMkRaBG2z9NiezpVDBGtASDMEfiti55GIl98FZ57lFr1I0/A78+j+BLvg+AqKFKShkVKtBkDWZf9h6m+h+l/c1Nc0AC3mi1ltLzkfNg2LQGrze4qSs0o67SNsw4JnKMHHXq0AlwebXur64Rd15yTuVKmjun6gN1rO/ml9kaNLCdhEzRs/Zb69NXkmkLd3dppeO0QbUYeJZHRKOinMuMzlgUnmgZyYxoQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f6fee05-bb5f-49cc-b859-08df5c393c3f
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:28:20.5549
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DGz8RMUw5Vd0EP/byADR/1jPmg1/ZcapnXY9pe0CCtD1afwVlKjHozzKNPZgZLPZBU3E0e5bCI91xlM2Z/EvFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR11MB8758
X-OriginatorOrg: intel.com

On 16/12/2026 20:09, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf/core: missing cpus_read_lock() or smp_mb() in
>   perf_reboot()
> --
> 
> commit b29eb758ebd87d9177552410f1bd749f422a906b
> Author: Adrian Hunter <adrian.hunter@intel.com>
> 
> perf/core: Stop task events at reboot
> 
> This commit sets a perf_shutting_down flag in perf_reboot() so
> ctx_sched_in() stops scheduling events onto the hardware, then sends an
> IPI to each online CPU to reschedule its contexts and take active task
> events off the hardware before exiting CPU contexts.
> 
>> diff --git a/kernel/events/core.c b/kernel/events/core.c
>> index 3f66e3184d809..7af1f8ef92d0d 100644
>> --- a/kernel/events/core.c
>> +++ b/kernel/events/core.c
> 
> [ ... ]
> 
>> @@ -15582,11 +15589,32 @@ int perf_event_exit_cpu(unsigned int cpu)
>>  	return 0;
>>  }
>>  
>> +/*
>> + * Reschedule this CPU's CPU context and current task context, for all PMUs.
>> + * With perf_shutting_down set, this takes all their events off the hardware,
>> + * but still leaves the contexts scheduled in, so their state stays as usual:
>> + * the contexts are active and the task context is cpuctx->task_ctx.
>> + */
>> +static void __perf_reboot_resched(void *info)
>> +{
>> +	perf_pmu_resched(NULL);
>> +}
>> +
>>  static int
>>  perf_reboot(struct notifier_block *notifier, unsigned long val, void *v)
>>  {
>>  	int cpu;
>>  
>> +	/*
>> +	 * Tasks keep running until the end, so removing CPU events is not
>> +	 * enough. Stop all events from being scheduled in, then reschedule
>> +	 * every CPU, which takes whatever is active off the hardware, including
>> +	 * task events. A sched-in already in progress on a CPU completes before
>> +	 * the IPI there, and any later one sees the flag.
>> +	 */
>> +	WRITE_ONCE(perf_shutting_down, true);
>> +	on_each_cpu(__perf_reboot_resched, NULL, 1);
>> +
>>  	for_each_online_cpu(cpu)
>>  		perf_event_exit_cpu(cpu);
> > [Severity: Medium]
> Can a concurrently onlining CPU miss the __perf_reboot_resched IPI and
> still see perf_shutting_down as false in ctx_sched_in()?

[...]

> Wrapping perf_reboot() in cpus_read_lock()/cpus_read_unlock() would
> serialize both on_each_cpu() and for_each_online_cpu() against CPU
> hotplug and order the perf_shutting_down store before any later bringup.

By the memory model that is right, but it cannot happen on real
hardware, so it does not justify a new version by itself.  If there is
another version, I will add an smp_mb() after setting the flag.

AI Overview:

perf_reboot() sets a flag and then sends an IPI to every online CPU.
A CPU that comes online at that moment could, in theory, be missed by
the IPI and still not see the flag, because nothing orders the store
of the flag before the read of the online mask.

What matters for the importance:

 - A CPU has to be brought online while the reboot notifiers run.

 - The new CPU reads the flag when it first schedules in a perf
   context, which is microseconds after it marks itself online.  The
   flag would have to stay invisible to it for all that time, and a
   store becomes visible to other CPUs within nanoseconds.

 - If it did happen, that one CPU would keep its task events on the
   hardware, as all CPUs do without this patch.

AI Analysis:

The window:

  CPU0                                CPU1 (coming online)
  perf_reboot()
    WRITE_ONCE(perf_shutting_down, true)
    on_each_cpu()
      reads cpu_online_mask           CPU1 not set
                                      set_cpu_online(cpu1, true)
                                      ...
                                      ctx_sched_in()
                                        reads perf_shutting_down

  CPU hotplug is still possible here: the reboot notifiers run before
  migrate_to_reboot_cpu() calls cpu_hotplug_disable().

Why the bad outcome needs an impossible delay:

  - For CPU0 to miss CPU1, CPU0 must read cpu_online_mask before
    CPU1's online bit is visible.  CPU0 has already executed the store
    to perf_shutting_down by then.

  - Between set_cpu_online() and its first ctx_sched_in(), CPU1
    finishes start_secondary(), runs its CPU hotplug callbacks,
    becomes active in the scheduler, and switches to a task that has
    events.  That path contains many locked operations.

  - So for CPU1 to read the flag as false, CPU0's store would have to
    remain in its store buffer from before CPU1's online bit became
    visible until CPU1's first sched-in.  A store buffer drains in
    nanoseconds, and taking an interrupt drains it too.

The memory model does not bound that delay, which is why a barrier is
formally needed on CPU0.

Fix, if there is another version:

            WRITE_ONCE(perf_shutting_down, true);
            smp_mb();

  With the barriers that CPU1 already executes between going online
  and its first sched-in, at least one side then sees the other's
  store: either CPU0 sees CPU1 online and sends it the IPI, or CPU1
  sees the flag.

cpus_read_lock(), as suggested, would also work and would also cover
the existing for_each_online_cpu() loop.  perf_reboot() may sleep, and
perf_event_exit_cpu() does not take the CPU hotplug lock itself.  It
adds a lock dependency from the reboot notifier chain to the CPU
hotplug lock, for which iucv_reboot_event() is a precedent, but it is
more than is needed for this.

