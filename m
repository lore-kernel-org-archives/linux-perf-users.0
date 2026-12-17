Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797539453;
	b=BSv9EfjQJGbtrdXgqiB6sEzW5U74pnzbfcnP+Ft4E13ukcXMbIG7B+JRtvj6RpSbLKyc
	 wzynzXeONhR6LG30tnxikth5FOJdtvnIMtfXpW2vMRgI6WDD+ucH+YccA0E021RNaOaT0
	 /anx0XRio4woM2IJfej6G610CBaGRDXGoVNl0MZeAznaSYjQ4xa9ZkeQLBEJYxe+e0UFJ
	 YXno8JouwAYvZ36IlL40o4CTg6kjIelz33N0aUrn7zPrP5eI7NYhvI4CWsOA0sdhVCtbU
	 WMf44yx8AvT/NnNNlX6l3roOAPZVIx84eciXw/q3AYW5keuquaLEUVtY0ttpl+X0nfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797539453;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=QyrUO9/BClqBUpJ7tg3rLXZKgKTsNI8IqCiPG23gJGY=;
	b=ZpcHYxTgWBcVCpBn0Rg+el/XaOwTQHkGCb8j9P6D5pvg1RuRnEFA6KL5m+Bmx/wDxzMa
	 5KyX6sIxgie1A8Z56FPY4cI30snu4uXpVOSa+8P/PcE2q6d/PxybPAn8+2Ox097l51ZtW
	 Nb3mcoKeWJMLTp12rPmcu+Dkxzej2cGyD/iLkOgQwXmMZugcLR0imhimcVJIhbugja3S3
	 WjRGLS9KbOTzP0vAAEDAJzB4ciAo3pXfFS3hgoJqoCRlMGqrf0m3X5f8oDNzL/rBtBmV3
	 Z1j5n97XjiLx4W+ynDbJQYuQiOxAaYAml9qXGqfAX10n0PIwzODlN15YVdXs+eDBJrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZSG2WCZx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A0F606A323;
	Thu, 17 Dec 2026 20:30:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A0F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZSG2WCZx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797539453; x=1829075453;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=QyrUO9/BClqBUpJ7tg3rLXZKgKTsNI8IqCiPG23gJGY=;
  b=ZSG2WCZxQ4dw/VNNPunIbNWY0uFOmFGslgBLzE33+dga7BY+yFj6bdGb
   nci2UpxTzlxMj/153WVbwSy4HcPRz/qhP0tM4UxOLJ4KK/1vDG8mpzEWH
   lGHcMIMZVlbhk/W9RBIkgwaJalu0Ocuw4eXZIOxSTfryUozClt37UP1wx
   a11+w8gBV8Eku6VyYwZFmbrs9lOENSKtyosgspSuzUwZECe2Nf5V0sx9Z
   mNH/GU9ROrECpE3wF9a9XhJwTy+Dp+vYdiOk6jUjgbLQJyFfF8L9qY8s+
   W2eCVuPdfVUxNMe5iiWN612bEc9ORCugw22yxPRN7v1JFL0wHSY01fQaJ
   w==;
X-CSE-ConnectionGUID: FNmCbvB+QBWy1gm5ACYlmw==
X-CSE-MsgGUID: lZu/0LVTR72Dj3uIsQK+XA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6708631"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6708631"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:30:52 -0800
X-CSE-ConnectionGUID: lGJ8Rj3tQJ+XTDqCqd1zcA==
X-CSE-MsgGUID: td5G6v3aTF+q4B//34S4rg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19444976"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 12:30:52 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 12:30:50 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 12:30:50 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.5) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 12:30:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tix0q3Ip2PbLzOdjuLwSM0u8ONpUCRPbNgXDuTlXIUIPxwBqRkia7Fk76TOz6SqSt09THkf4ZvmQZTR1Clmkrfdo5esAtN4TQbIanHVOgDdAgQdW2VS6l4QQHhFHb6LTtQwIppgWWjx3CJFP9igHtnBuLME3YocKEblSfNkRfRmwS8UEeu9b7XJIcyVVyGXvPZxAcAGYZLOyMqiLfI+T25ERDx0kxBNlrocKtAezdw6w3yZBxsj1G+v39ue5JPqf7sRmGw5hbsr6EnT84oqExsqwrcg/4jcHcIlW4/Gd7YjED1rFvyR4Q3/dFESMUykzpG/2ibrH+E+NXV6LWGnpgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QyrUO9/BClqBUpJ7tg3rLXZKgKTsNI8IqCiPG23gJGY=;
 b=fy5XecI+RekoLLzrURnS87RbMCvb2RaqWtINYd23/HKsvQIP3l5I+yRHhqRVhLqmgrTC4jeQmUGwboVvR4ldHHJz0boEx23N4mnPw5oI9p2ri4U3L6PiuBKyhx7JmCzTf6KsqxCvuDiPnm4bpr8y9S4qbXqLsgIZ1ud+W18jRokGxZxWYOtURyjc+RKM31zCiHnlf+D6sv62NXDYzxB++zwDFy5A2T0wOGMcCnchf8/faB0lBisEe0C1Kux8OR7hqfUhUW1CDUvvlfpbJESensfXHs1mwE5PYM1DpEEIT72eDXUQ5Wmy/V2TAojAX+tlBQSpKkwfU1qKFucZWqYLhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7215.namprd11.prod.outlook.com (2603:10b6:8:13a::13)
 by IA3PR11MB9184.namprd11.prod.outlook.com (2603:10b6:208:570::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 20:30:47 +0000
Received: from DS0PR11MB7215.namprd11.prod.outlook.com
 ([fe80::cba:8493:6cff:5cf7]) by DS0PR11MB7215.namprd11.prod.outlook.com
 ([fe80::cba:8493:6cff:5cf7%6]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 20:30:47 +0000
Message-ID: <2bab29ab-05ab-472c-8624-5ec2c887f90e@intel.com>
Date: Thu, 17 Dec 2026 22:30:40 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] perf/x86/intel/pt: Fix output offset for regions after
 a smaller chunk
To: ZhengYuan Huang <gality369@gmail.com>, Peter Zijlstra
	<peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, "Arnaldo Carvalho de
 Melo" <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Mark Rutland
	<mark.rutland@arm.com>, Alexander Shishkin
	<alexander.shishkin@linux.intel.com>, Jiri Olsa <jolsa@kernel.org>, "Ian
 Rogers" <irogers@google.com>, James Clark <james.clark@linaro.org>, "Thomas
 Gleixner" <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>, Dave Hansen
	<dave.hansen@linux.intel.com>, <x86@kernel.org>, "H. Peter Anvin"
	<hpa@zytor.com>
CC: <baijiaju1990@gmail.com>, <linux-perf-users@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261215125252.3730949-1-gality369@gmail.com>
Content-Language: en-US
From: Adrian Hunter <adrian.hunter@intel.com>
Organization: Intel Finland Oy, Registered Address: c/o Alberga Business Park,
 6 krs, Bertel Jungin Aukio 5, 02600 Espoo, Business Identity Code: 0357606-4,
 Domiciled in Helsinki
In-Reply-To: <20261215125252.3730949-1-gality369@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DUZPR01CA0010.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c3::12) To IA1PR11MB7198.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DS0PR11MB7215:EE_|IA3PR11MB9184:EE_
X-MS-Office365-Filtering-Correlation-Id: b8835cf1-305a-42a6-3ff7-08df5c7ca178
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|7416014|1800799024|11063799006|56012099006|921020|18002099003|22082099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: uBqnFdHxF0Mbfph1/YSz8X6Ml5zVUm6NYiF4uhMAdiuxMHODmP9dfhiUCI1teifbzM04I1ouQ6U6vDuRTIBW9jGZnfrt0VFbHyJ+0p4sfOC3K01dNzQXgqBbXXfaoHrEUbd4Mg81l/jq9iAivkbO/tZvyLwLDiN4hIS1yz9RPtyvZ4gxGXkkhK2VzcaE+7UysjWGeMfjVw9a4OlxSRZA1ZphgfQe8CIhdGGJw37NIRYGXu6noN1THSNTuoiwiuEIDyEFCm5wpy2geg00+EW1lq4ooRkbXR+h1wQMfxvYcqNxPI/NTqVK139hdThTpldvlnp5vlu+9vn8X9wEXjvr3QcZGncXUEQUZHbJPF+bdQ/Pct8HdaoGlxLlY1uMvwTo692RH15VAaOY+VgWn0EDkJziUNZOLJDZUniJBEVOZyBNZTuDby7Fgnp3SuuY+KWmP7XokZLgWCOqUgwAwKRl1iVlH6UqhcwcAmhYIc1DS4olSPxzkYuoKD4zvbE2CxyZHtSwd0NctmTUcDbht3XW0AUUUFwq/rQyk9pK9hwWNFpvD+3Mm+QlLGkkWhEYsf+Sh2vn7qInYt6mezR264WunbgBl/6dS1jMcjOXmpoNv7gVK2tbY432z32yh9o9rlfSx9slrOUjS30UJQvcdpQmRW92JuAbCOqf7HRAbA5AqVZI3h17Kk1v5txItq9K4Jxdn1uzVwlXBN8e3ovS+zwtgw==
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS0PR11MB7215.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(1800799024)(11063799006)(56012099006)(921020)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YXNGUnIwV21MbFZNS2h0TFg0WitmeFVlNGRHVWJmL0dGRms5SG9iZ3ZYa0xL?=
 =?utf-8?B?bzQ1MktkMmg1TWJJaTNnUWNTUHhvS2ZJOFdUb2RPMG9qZ1k1N0l3akpZd1Jn?=
 =?utf-8?B?UzZoSDhjZVJSSDVjbXUvVU5vanU5TFJOZHlHNmwxUDk0c01RU1NXT240NmpI?=
 =?utf-8?B?QmRBOTZ3L1VGR3dFV1VCNkMvK29US01jalp0U09hS3RXSC9BZ3gzeERtMzV6?=
 =?utf-8?B?bm13UDFEMEdYYmluc1RqOGlLRzNncnRycGRXRldRc3J2Yi9HN25oN3dOWWc1?=
 =?utf-8?B?a283QUphUFpicVRCRFh0M3BZVEVKVGIrVjFLelZXekxhUDVxMlRLRk1SSGtQ?=
 =?utf-8?B?dTNuUURQMWpnNFZQMXQvN3RwL0I1SWlhZ3pTY1BoZDdNSWdDa2pwVy8rYnNW?=
 =?utf-8?B?N0lIUWd5SGV6TEhBK2xLODFRRytEcTlxcXBZUmU5T1ZwcVIzRHlsS0M2Tm1M?=
 =?utf-8?B?WFpJN0UzQUlzNHU0REVkQTR5UjJ6OHZ2dWxaOWYxRDMxOWJSLzh4V295VFE3?=
 =?utf-8?B?TWZiZXR2Y0REREQ0S0F6NHZSNm9QWFlIdjBYK3FOQVJ6UVRwa01OZ2hiYXpJ?=
 =?utf-8?B?MlVxVzRUdWdlaDltUGxrRWEveDM5dDRiQ0tMS1NVZlV2alpQM2U4VTNCY1Zw?=
 =?utf-8?B?a0YrUlNKRms5czIyd01kVVB1L2tkOHFKOUZTK0NsT2xVVVJPRld6ZmhkandJ?=
 =?utf-8?B?MnpPNDlVTjNRTWc0TkZNQWpySGN4dmlRNjhOU0pVWHJxYzY5bGVCUlBxZ0pF?=
 =?utf-8?B?UTJXeU1MLy9TbkhMbFhNRTNuK0J5blpKeXdYRnlhME44Y2ZFOW9OYitsSGt5?=
 =?utf-8?B?SXJXc2tDMTdtVjNzdHdRazB5dDB2Y21WY05Xb3VuTlY5Skt4VzhtaVVsNjhU?=
 =?utf-8?B?SHozUVFaekJsWWh5Vzh4d2Fncnc4NVdwV3ljcmtLWUUyVnErM0FyY0xsYkJY?=
 =?utf-8?B?T0Y2QlpJVHFuRGZqb3ZKUHA2d2pqTHhNYmJQa0prNi8xa3lRY0prZ25tbldB?=
 =?utf-8?B?bSt0cTMwTG9ZK2tUazViOUFrUW5GUytEdExWamVvL2ZNd3YvT3RpenpWWjJk?=
 =?utf-8?B?WE93clZSeUxBamZqSDlZQnVSS21teGR5OGtNNWlLV2dsNnk0bFI4QXF0blBQ?=
 =?utf-8?B?U2NjMFI0anpLRVVvZjc5K25MM1JJTkhCakRsWWJvTTAzKzdaeTd6RGtVdk5P?=
 =?utf-8?B?anVSczVBTXhodExYZkhVaisyNnc0eDlBRkpnejhRZ1F1OEZNOFJ4eDVOMGt5?=
 =?utf-8?B?c29tcVJ4RFAzaEt6S1hucCtVUE5SalpaWjRQci9vRE9qZGx3cTc5bnk2K1Bt?=
 =?utf-8?B?U254MVdkUDBkVFdBaDZCWnVjblJjc2lrUFJkVGxYSWRkVnRlTTREdFhnRW9P?=
 =?utf-8?B?VVhTbDlSeTNpOVk2ZThtU3YrV1dIa0t6Wmc1c2FCMW9XZmVDWXEzTGJmNDlE?=
 =?utf-8?B?TGxXa0NORi9SVU1jeU5LOXJ4M0NrelRyMGxHNTFoVVZybE5HWGduNTZ5UVVH?=
 =?utf-8?B?eXVYUVhYUHVjR0tlNUlHQ1ZCY3h5WDU2UWV0OHFINk01dGZjK1gvL2RQZ21N?=
 =?utf-8?B?RnQzS29GeUw1S0FKdER1bUFZTHhMS2VhelRjZDRJTG82YkhuUmZNT3JGdUkv?=
 =?utf-8?B?R2hrcEhUUWZMNTVwb0paQXZrdDNwREVZN1NaMGViMEJHUzQ0cGdXWEY1Zndn?=
 =?utf-8?B?a0VXTUlDOVA3TzIvSUlqcXlEcUs5bXlTMWRDcXBqVk1oWWtXcTVvSWp0RjJm?=
 =?utf-8?B?aVh5RmpZb2RYQUZKSm5RT3BGblhreDRMYzROekxGajZ3aU9kUWV2SFJPUTVo?=
 =?utf-8?B?Um5TblFJS3o4MHR0Y3dUREFQODlZalkyM2s1WGRzUkx6WVB5M1B0ZEpldytU?=
 =?utf-8?B?WXBCSWRERTNyak81Y3cveThYNWlhUnl2Zitia3lIcng1eWU1M2VVUms3dkVl?=
 =?utf-8?B?T1ZlaVVQZFZqMkMzSkJwRU4zaUU0Y1k2YmoreXowWUVSL1AvNFJoM2hvMkxh?=
 =?utf-8?B?UTBlc3htaHRJT2tSbDQ1V1hldG1Ia3lOd1NRRHRlZzAzd1owb2wwdmkvTVlL?=
 =?utf-8?B?VEtnRUFDTEUrTForYzZYSlROckNsVzgrSmVrYVM4dEVPWnJCakdzaDZqYVF2?=
 =?utf-8?B?OTI2dnVnaXhVS0ltc3pEWm1VTU40bmlma2NNUmdQSlpLZFhtT3orR0kxWDJP?=
 =?utf-8?B?QnorMmtHbmVjNVdzUkFQaWtmTS9TeWJQSFIvbm9IeXNQbk1TQ1gyeGMwK1Bh?=
 =?utf-8?B?SkxxTHJvWmtRQmFGU2dveDV6ZkZBeXg0akJBTTdTa2VoczFtY3NGQUtlMDF4?=
 =?utf-8?B?YkVrV3BUWkFRQ0t5VElIMUxCZkw4S0lodHFWWi9oajN4ajRHWmsvcy9VaVpi?=
 =?utf-8?Q?h/KqNRBUjaHp5Clc=3D?=
X-Exchange-RoutingPolicyChecked: YkEatR2UNcIA3Z6RsYT1j93iiASf4li8TU1w7no9Q4Vg17qYd5CMvZnqLLS60aESkXWUBUyC4NVHD2LdJEmUf4kOgSYcem/urE+DORGQA0Pe8dHbxwl9HsEKZHbbQZTQ6rjUqX10VPOKPAm6xGbfpCDFEZEpA2/yl60M39qOkXvIzZYiAE7M1Wqo8IpQLQ35GXLkwXNW1M/iByw1dT/+tcsLOcR071j0cNfIAamSTUvWA5V5O3HD0EjNXIm/PDZ/uUQGiCA+S5Vihp24WVO4fJW1hO5eotdSCsGnGJsJ+iQysPBxA0w7DIiMrUja3z+ETmjFwpWhHkf1iU2digQDHg==
X-MS-Exchange-CrossTenant-Network-Message-Id: b8835cf1-305a-42a6-3ff7-08df5c7ca178
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7198.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 20:30:47.5615
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ixGYZcs/zavNNtw/DRgXMLFdQG4RBTifoSxXJDnKSgOs3JLj52PvSR15FtWEJiYnueQLU0LBOBgIkQnQppFD5g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9184
X-OriginatorOrg: intel.com

On 15/12/2026 14:52, ZhengYuan Huang wrote:

[...]

> pt_buffer_reset_offsets() programs the hardware to write at
> 
> 	head & (pt_buffer_region_size(buf) - 1)
> 
> within the ToPA region that contains the AUX head, which assumes that
> every region's position in the AUX buffer is a multiple of its size.
> The regions are the chunks rb_alloc_aux() got from the page allocator:
> each chunk is first tried at max_order and rb_alloc_aux_page() falls
> back to a smaller order only for that chunk, so a buffer can be
> 2MB + 4MB + 4MB + ...

[...]

> [FIX]
> Compute the offset from the address of the page that contains head:
> a region's pages are contiguous, so data_pages[pg] minus the region's
> address, plus offset_in_page(head), is head's offset within the region
> wherever the region is in the buffer.

[...]

> Fixes: 52ca9ced3f70 ("perf/x86/intel/pt: Add Intel PT PMU driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: ZhengYuan Huang <gality369@gmail.com>

Reviewed-by: Adrian Hunter <adrian.hunter@intel.com>


