Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797491490;
	b=IVXprvcqSUUdq0LzLrVeF9EqDs27QDphJMz93qQkRrRjMrBDzK6cuakaJM1B0qlWDepZ
	 j/q6LmYpSC13q5OqEhmQpjGZbwrLutRmPqgcw91EtC+MnD4wMed12YDWp0CuhPCaNanCM
	 GQdhkqArF7/nU7OIjkC1pVnwyq1pDpVEkvd0k6LTXJQWv3eb6pdoChtUBCLLqMMYZuFFS
	 jI1MEJGa0TjEr7Tc1VVAQfDrdAKVre7rOWhrWS4Xk36D8jEBtWtZj6hZ6s9wEH/4c38qB
	 IXELinP/1KZLDluu0aoduPbSCS5O7WTp40NY8IQzE2hQA/J50C0D9NWuuaXJrFsBQQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491490;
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
	bh=T15PPkI8FjtMEhbieEaNxqBH6eWdbbjdhy/c5W/2zFs=;
	b=YM6Avd+iGxOfXAezReAUIWxXBIeCY7CaM5JtdzywRzJ2EaYYg6Pqxc3/tCfJTlaX0Y3E
	 29B19IAeZOPauRivEAe+wd/31hTlAADv1E8bKAv5KjhuJBdTj8tW+FUR2B99cjwZ6qDBU
	 cy0nr0pu65QtIAkNLBn7Xghxxijsr2z1rU1tiC1PTzcIEqBtg2e5f+kwsPBPzGkTP+7yD
	 A0VWEWh4T9dj5MXAzWIHUC+8fPdiig+RIwis6hoIU7sDNr/FKJ+T9UuDMCVoLsm1k9et9
	 YAXBHWg5kMUnsKGOlJ54/DYACN6D5bnyVn8QhWm/1WQIP7UiP+dL91fgwpSel/j9Okw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ra+Zsudo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032A1606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 07:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 032A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ra+Zsudo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797491489; x=1829027489;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=T15PPkI8FjtMEhbieEaNxqBH6eWdbbjdhy/c5W/2zFs=;
  b=Ra+ZsudoKH1J+zAUNsq3JBfcVdPSRAhif/DSvN4FA5wwigJkfNxAcpm5
   y6xMhxiPcrhQEOd5aRuY8VW39XePYzI5E68SjJ8xPs+zLKf9d9KiEhCbB
   UYGnlVuO4JvyHfnxpvJDVgBmNMVV319wVE6KDwvvElLdr8UAmKoGsCHSI
   lFAx4Agg6AcwQfVHM/M9i5QuXk+XCDCcB6mHDh31Hn4hjCXxsQV13F60U
   R9ddsx7bdVUGqjOey69f0Lg8JbVFdrEjdy1/J5H3UlaQTBQ0XK3XlLvxM
   uXSRSXn13nPXabvWM4ytYqEksrDkdMO/McfYHaSu/0Rw2WYAHB3J+yYDV
   w==;
X-CSE-ConnectionGUID: 3yjhCEmtTrShmzpCIaDRPQ==
X-CSE-MsgGUID: LwR2qXWMTES5/3H0CeMMDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6646287"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6646287"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 23:11:29 -0800
X-CSE-ConnectionGUID: pjdJg9EoSX625bLNutrQXg==
X-CSE-MsgGUID: S0+S1upPQHqtC0A7oAYDJA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17691565"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 23:11:29 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 23:09:44 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 23:09:44 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.51)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 23:09:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UQYJhLKgJygase205mfKQaij0U/yI30eZyzt3Ffsw+SZIw3MveWBMtmFTxwZtifBmmkAYBmnNKNDWgtwM1kqYJ028w8uQwe4METmmeciK4dK7MtFOY7gmnowfX5vq5JW+Jx8DUlIT/HMwDLeYe4OHW2Cr9CkhFtw1u7Klh9h+DyWrcks+hMxs6itG/CeqvX5x7v+0yPV4cFYWer6vjkfX4srsJLPSxY2i6Kf+YFQFOr3WV9ZsKrnoROUQf6t9v5EpdW/vKHHP5da+oXLmy8MTVlXU1kUwZ/lEtrX43WGfNWOkqXY6EkADD6dS9f4XxZij4SVxv4kH2wTb3M4MB3p3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T15PPkI8FjtMEhbieEaNxqBH6eWdbbjdhy/c5W/2zFs=;
 b=stfrXyWV+LWr8lgXgIZYg9QRkkTgiktYXR1PXHBFYEvHuJNr5dZrWDF2mwHWJxaq5xVBxxhKMszIWgebcUEWJJg+5DOUL4Ou6XxsJcA2Ol5mWimLUhzk8+JKJ+VTPQVsHqKhzSdaC/nXnkrPV/xeiXNvPfmznHPde6uxWQ3sPt1xUW1u+XQO2LFcbmVDwY4e5vLJ4v6ckD9H0ehiV3rI+XzFA2EeHW0sS8AHVA7Z3dj3K3LQTdJKPDJf7wI0ryRyaUMZ857VViE/cqfislvBEsQIDHVrUxI4ZMqa9kEFUti14ZKL3FuU4i2c3RQbXFLepG7riCgMzc21LWsxhptZcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7198.namprd11.prod.outlook.com (2603:10b6:208:419::15)
 by MN0PR11MB6033.namprd11.prod.outlook.com (2603:10b6:208:374::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 07:09:39 +0000
Received: from IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456]) by IA1PR11MB7198.namprd11.prod.outlook.com
 ([fe80::2c4e:e92a:4fa:a456%2]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 07:09:39 +0000
Message-ID: <076b3222-1f9a-4532-a0b6-f7b687200678@intel.com>
Date: Thu, 17 Dec 2026 09:09:34 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH V2 02/14] perf/x86/intel/pt: Stop tracing if VMXON has not
 yet happened
To: <sashiko-reviews@lists.linux.dev>
CC: <linux-perf-users@vger.kernel.org>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
 <20261216173958.102826-3-adrian.hunter@intel.com>
 <sashiko-outbox-273615@kernel.org>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <sashiko-outbox-273615@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0078.eurprd04.prod.outlook.com
 (2603:10a6:10:232::23) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: IA1PR11MB7198:EE_|MN0PR11MB6033:EE_
X-MS-Office365-Filtering-Correlation-Id: 9e755697-d4f6-4b2d-11b1-08df5c0cb6fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261021121427099003|261028144727099003|261009223027099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|6133799003|11063799006|4143699003|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info: el3+f8wGgOFDQEha1bu08M10eDmiuKsdXXFMxyV6GUWKnaT3UMKCzb+tm8FVsS+tN+EzdoR5KxwqdNOOMTa2r8gv8ZFY/RqzTPHnTSjhxjlGDgDTKF50dNuz+cdZxkfW7L54hQ5amVkgGzNYV1l6LCGBgC4akkAJ2aofkPBfTPq7VQ9ycwQDwrwiSM5AFEDm34HooW44AaanXJ9tswEeA+s9WaG2GT4GNUK6uSOPjxNTtJ0Jkj3QCX33OnExF5tepucWzgi2ucB2vm96z5E6NSnyFJAK0I+mQQTzcjVrXQNLB7bYqfud9UYskAh6Qwx03J5/VCm4DamKeVKTI2yk9DI4KmJXdWBK+z7S4fDV+qH+fb6VtmHJQz+G3k2+QSVMyv8DSGV4VP87Y69fAdsVBhWCPf/sWmmHWLERWUN+/aR008MMblp29hAOguMt/Ha6dCzrrF7AArplyGf/ClIgEtpsnwAHm97Db2Gx939NcdTkIhDguRabWUUmgP7Sr3PzX1X826Q+F4DVJS5V6LfbcaOOac/SRl03VHHC3MH2xbL16zFz0ZFjAdxZgu3uPv1KqJdufoh6zVxPFNdvLlkx5/4bzLKWZ1XE+7mjcvYojGeuB6bSJzDJC3V2HaMwpJjc4odxvHW0tKXyyMoTSxXQFMyWvnHpd9XfzWVGoXjpHWo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA1PR11MB7198.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261028144727099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(6133799003)(11063799006)(4143699003)(56012099006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z1NRbFAzdndmYkQ1dm9iL0wrTWkzRWdhR2hnZnV1TXV1KzNaKzFzYTJXZ09V?=
 =?utf-8?B?QWNHdVlrK05aOGtFOWZWaE5TYXkvdkZOK3kwdTZUQlVoSHl4L29Bb1d3N2VX?=
 =?utf-8?B?dDRkVlZ4L3c3eWt5Mm1ETXhTSEc3RCtnVUpGVGhZYlp6aXAyRUthT2xsVHVQ?=
 =?utf-8?B?c1dwdDJ2Z1F1TFF3anYxTjZpNkRyR3pqbW1UeW1PaTBOT1l3RDJJaWp0Tmps?=
 =?utf-8?B?cG9YQk1nayt5VzRaMUJGZkk2Nk1NUVM1aEU0Mkw1c0h0UzBjbEZQMTZtbUNr?=
 =?utf-8?B?aEx0b1cxVE5ncXdBa3B5LzUxVm9TYW82czY3R3d2RWJDRHF3aEV3ZDk0dWR3?=
 =?utf-8?B?cXVzYlBNejlOZExQeEVrYUV1RTI3U3ZPN2dtUWJOZjJRc2xRd2U4c3YrR1pX?=
 =?utf-8?B?WWF1bmxvZW5lY25jUG4vdVFnVHg5cjY2LzJLR3JNUjltSGl2NzZ5Q3BEVFUz?=
 =?utf-8?B?Wmo4dC8ydjV4VzVEVG1jU0VTdHUzTENIYlhRTjVtUGpETnI0N0htY2FJVWtS?=
 =?utf-8?B?Tkp5SjBkbG1JZGtHSWZ2ZzR2a0VPeDBBYUN5RjJJdmxvblJ4dTRDUUZIU0hW?=
 =?utf-8?B?T2s2aW5sVHFjZUV3UUJ0bnA5M0V5TzlJY0RSOEpvQzJLVUx3TTlWSVdBbGkw?=
 =?utf-8?B?aWJ0YnJkS1QyaFdENnRVZy9tSzFNTEJYbjhncHlEcDViRmNteVpRN0NWUkNX?=
 =?utf-8?B?UFp0aVNGT0U4TjNFNHZ0MTcyWUZVdUhFK3Q2ckkzVmRBSjVDSnZKaTl6VHVR?=
 =?utf-8?B?RG9HWGZqL2FBcVVvRm9FVE5uMnIybGU4cmp4MlVLNkJUWkZJaUdrdkZ2Vi9q?=
 =?utf-8?B?SXBwN2xuTUMxUXBFOXgyWlU0WURpZkhQbUROQi84M09yc3VGVklPYzYrVjFN?=
 =?utf-8?B?b3pxK1BoTzJoUzJHWEtoQ3N6UEs0bmd3US9yZjk1MFBQSXovVlFMZEZZcDk0?=
 =?utf-8?B?N1V2SXVhSTI2ZmtJeTBCdEsrdG53MVp3WE5hcUp6bnRPYkthMzB0ellSc0Q4?=
 =?utf-8?B?R3Y2aUlrOG1odXYvcmtSVWNmZm5ZZGhaUTl2VDMxVmdIaUxTSFNNQ2tvNGl5?=
 =?utf-8?B?UEgrNXNwV2ZubFRWQ0NxcXo2YnIwSC9xMjBZMWlwRGtBN2NTNmFXWjUyMXlw?=
 =?utf-8?B?RDJESDBiZzFrYU1CZ24wQnNuQzVLcXd6ckR2R1UwbkZHOHhCeDlFOXBOU2dw?=
 =?utf-8?B?MzRBZ3R0TjQvYUNGclp4TDVpU2ZyZXd6UGVzdUcxZDMxMDI4QUdEUWtCT09B?=
 =?utf-8?B?OXlCR3huUCtRaWJBSzFGRHBiNUd5OFgzSXFHdi8ycC8xS0tYMXVLUnFvSC9G?=
 =?utf-8?B?RnRUKzZaMVR1YUsyNUlhYWlZSWFxZlNUSmJUNnNzSVBVNTFlRFN2TlRvYjFy?=
 =?utf-8?B?czNsQnk1a1VVYmtPK1lRR0Nuak9KWlpQbEVyQ05BUForYWhpL2VPRndvbU9v?=
 =?utf-8?B?U0x0YVIzM0U0V0V6T2FEQ1h5V0JaUGMyazV6bVVmTXp0Q2w5eFFqNVVYb2xO?=
 =?utf-8?B?cHE1aU5JZTB2K3lTU1NvTlQwV1pKR0hDaHVPRXd0T2tSOEhqUktoV0dxSXN0?=
 =?utf-8?B?VFR3SGtWa0E0WDZzWFN5VTdqSlBRYjhFK1UxbjYyQzJPbmhzenU4L3FVQ3pF?=
 =?utf-8?B?ZjJRMjlYdlZWTGlJWG1XOEpjYXY5RWY5YVI2UXZLalBSN3lOeTRMTk56WFE1?=
 =?utf-8?B?U2dzM2ZUVW5TVThjUWxlNk1VaG1LaFFGMW0wWk9BT3ZsZzZweWhad1JtRUhP?=
 =?utf-8?B?RTg3bzU0dEZtemg2a3Y4SjMvRXo5VmJaaWpkekNPV3FEQVdGamkvVXBtd00x?=
 =?utf-8?B?cUFrSGFYWkl5MkdUaHMxcGNiWk5lNnA2Vm45ZUJSZlRvdldNakx4bWJNTlBl?=
 =?utf-8?B?RUlPTStaajhHalhxVERyOTR2bVFiSWJwb1R5aDc4aitMSVRaYWE4OWtmOU03?=
 =?utf-8?B?a21sbFRvVldqcWNIaTZGK1MxWldPbEV0OEpCRjRPa2Q5eVlzY2swQXU3R2JJ?=
 =?utf-8?B?TFFqVW5tbGxIdmd0Rit1dU9jSEdsZEgvb0N6NTRYd1VBcmxNeFQzbkVCeW9K?=
 =?utf-8?B?ZjVIS1RPMXQzNHNybSs1akxxYXdZQzA4d3l5UHJBZGNycVd1WWVMU2txQ0xU?=
 =?utf-8?B?VTNtVFRxVEVUQXVKT1VLajJtdW9kZGRSTk41ZndWSENYdzBmUCtYeVNZeGl3?=
 =?utf-8?B?Vjl6ZzdUU2RCL0dPR0RCaGtVcUh5c04yMFRScUo5THdOakxqdjR1c2hmRllD?=
 =?utf-8?B?VC8vMWkxZlVXaHY5dWlKOWtDQUZlSGdxNXVrSHNKeFprTkNlTSt6OWF1YUpM?=
 =?utf-8?B?NnVDbG5OdFgxSU1UY1RpK0IwRk9qRk9sSjg0a3ErSGlCQU5LbGpVbDZYbXk2?=
 =?utf-8?Q?OAEy0jfDBwRCTbes=3D?=
X-Exchange-RoutingPolicyChecked: SmpECcJBuOy+ZoF5G+G0JuB7A2bXUd4ru5BhBpynnktG6uJaldTXehYczYoxdELYMpyRtZjWqGSyB5XxpYZ9Y7aLXdjJR/MzKpEEcoXhVRzE5CZIFMlYvavcj9ZDG037IcNRmF3Wq3wdzNF2rjxOTE2E66H+LBFB48hqIvOwYhGFRDTpbmDzjeB33iNS5GEAGJr0MqKY/7Pxd9l7k2OlOOBVNcuz4APqoaWS/Ifqu9voXVCbdyDPbnOEs3gzfa/zJDavi4aBIfJ3pzXbbp8a8s82ZwSBD7autthP0NOlNsi/hZ/nJ/W1y+mfAHssS6nrV85PMCBFyy2Vl3xlrgVr5g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9e755697-d4f6-4b2d-11b1-08df5c0cb6fc
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 07:09:39.2744
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sD1Udvv6G3hSzXPYPz097xLI7aAYFbJ7Klw5U8HEhqJTvZjdEKrKW+U3pDf6OqtkOyOC/2aBoXrnquNMMhG0kg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR11MB6033
X-OriginatorOrg: intel.com

On 16/12/2026 19:53, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] perf/x86/intel/pt: pt_config_stop() uses RDMSR instead of
>   tracking VMX state
> --
> 
> commit c9147fe1b9fb2763c6ec9062ea049e6375ef6c85
> Author: Adrian Hunter <adrian.hunter@intel.com>
> 
> perf/x86/intel/pt: Stop tracing if VMXON has not yet happened
> 
> This commit updates pt_config_stop() to check MSR_IA32_RTIT_CTL when
> pt->vmx_on is set and still clear RTIT_CTL_TRACEEN if tracing is active,
> closing the window between intel_pt_handle_vmx(1) and VMXON.
> 
>> diff --git a/arch/x86/events/intel/pt.c b/arch/x86/events/intel/pt.c
>> index b81ff0fc3bd09..f3718bc5fb9de 100644
>> --- a/arch/x86/events/intel/pt.c
>> +++ b/arch/x86/events/intel/pt.c
>> @@ -577,7 +577,12 @@ static void pt_config_stop(struct perf_event *event)
>>  		return;
>>  
>>  	ctl &= ~RTIT_CTL_TRACEEN;
>> -	if (!READ_ONCE(pt->vmx_on))
>> +	/*
>> +	 * vmx_on is set before VMXON clears MSR_IA32_RTIT_CTL, so tracing may
>> +	 * not have stopped yet. RTIT_CTL can be written until VMXON, and after
>> +	 * VMXON TraceEn is clear, so still write RTIT_CTL if TraceEn is set.
>> +	 */
>> +	if (!READ_ONCE(pt->vmx_on) || (rdmsrq(MSR_IA32_RTIT_CTL) & RTIT_CTL_TRACEEN))
>>  		wrmsrq(MSR_IA32_RTIT_CTL, ctl);
> > [Severity: Low]
> As reported by Peter Zijlstra on v1 [1], can this avoid the
> rdmsrq(MSR_IA32_RTIT_CTL) by tracking the pre-VMXON state in software?
>
> On CPUs without PT-in-VMX support, this adds an extra MSR read on every
> pt_config_stop() call while VMX is active, even though the kernel controls
> TraceEn.
>
> Since pt->vmx_on is an int and intel_pt_handle_vmx() runs with local IRQs
> disabled, intel_pt_handle_vmx(1) could set an intermediate entering state,
> manually clear TraceEn, and then set the final VMX-on state before
> x86_virt_cpu_vmxon().

[...]

That would work, but I would prefer to keep the RDMSR, because it is
easier to see that it is correct, and it only affects Broadwell, in a
case that does not really matter.

AI Overview:

No bug is reported here.  The question is only whether to read the MSR
or to track the state in software.

The RDMSR is executed only when all of these are true:

 - the CPU does not support Intel PT in VMX operation
   (IA32_VMX_MISC[14] = 0), such as Broadwell
 - VMX is on, or about to be turned on
 - an Intel PT event is being stopped

In that state Intel PT cannot produce any trace anyway.  The WRMSR that
a stop normally does is skipped, so the stop is cheaper than a normal
one even with the RDMSR.

Tracking the state does work.  It needs a third state for vmx_on and an
extra WRMSR before VMXON, and it is correct only if those steps are
ordered correctly against NMIs.  The RDMSR version depends on one
hardware rule instead: if TraceEn is set, VMXON has not happened, so
the write is allowed.

AI Analysis:

Why the RDMSR version is correct:

  - On these CPUs VMXON clears TraceEn, and TraceEn cannot be set again
    until VMXOFF, because any WRMSR to IA32_RTIT_CTL causes #GP.  So if
    the RDMSR returns TraceEn = 1, the CPU is not in VMX operation and
    the WRMSR is legal.

  - VMXON cannot execute between the RDMSR and the WRMSR.
    pt_config_stop() runs with interrupts disabled or in an NMI, and
    VMXON is never executed from an NMI.

  - If the RDMSR returns TraceEn = 0, there is nothing to clear and no
    write is attempted.

  That holds in every window: before VMXON, after VMXON, and between
  VMXOFF and intel_pt_handle_vmx(0).

When the RDMSR is executed:

            if (!READ_ONCE(pt->vmx_on) ||
                (rdmsrq(MSR_IA32_RTIT_CTL) & RTIT_CTL_TRACEEN))
                    wrmsrq(MSR_IA32_RTIT_CTL, ctl);

  pt->vmx_on is only ever set if !pt_pmu.vmx, because
  intel_pt_handle_vmx() returns early otherwise.  On all other CPUs the
  first condition is true and the RDMSR is not reached.  While vmx_on
  is set, pt_config_start() does not write IA32_RTIT_CTL and flags the
  AUX transaction PERF_AUX_FLAG_PARTIAL, so no trace is produced.

The tracking alternative:

  intel_pt_handle_vmx(1)
    vmx_on = ENTERING     NMI start is skipped, NMI stop still writes
    WRMSR TraceEn = 0
    vmx_on = ON           NMI stop skips the write, TraceEn is clear
  VMXON

  This was checked for each window (before the manual clear, after it,
  between the final store and VMXON, and after VMXON) and no hole was
  found.  The cost is a third state, an extra WRMSR, and about 10 more
  lines.  Its correctness depends on that ordering, and on every writer
  of IA32_RTIT_CTL following it, where the RDMSR version is a one-line
  check of the hardware state.

