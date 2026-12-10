Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.113
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796874963;
	b=NGLYofYtgdS33xYWppfaR6bZ1bfK293CrP5xlDyIUFrlCemM/tj1G9bLiKdjCWisO0t8
	 TKIdZNa1obIVt8VcNx6TBq1SGNlizWEcGszIlPHU0aCHcCXa9QG1M/7bJrgbCvB58UfT3
	 5oEPg44MpR2vHZfRxOL5NuUFja56UGsU1zuzLZ+BKNZiB/+TV21ryzNSh9XIQOtWkrr1Q
	 a1H+kH72qONzO7m0RTlhCNHYY9+vQNSq4yH4jxTlddPrf8DjPhSdadBIBnARr8ojBLlgx
	 iA6ZJ64LF0C3M0XyfPEduCAudJDUE8b7lxewc/UVJTjdxgUr5c3PiAk7yCZxWdsMO2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874963;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:cc:
	 Subject:In-Reply-To:Message-ID:References:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=sUoWYvcUGr/Skb/Jvmtjzme5oqhuwltOQA78T9pUwIA=;
	b=NfF2hdn30LDH5vcY2/VL+vsyjS9k9ExX82rTJlEFg7mN2BgM4Ew5wGhFHKNr7kpxHw5P
	 MFtFXQKdCo4aLvZbz8kOkEWVRUMp9bsQT5lFi0pxBaVAJET9owjoNlIQCMFFmlMbbSbw9
	 lPJOikivyuZwkFlviALJlFBCQ1eohlw1tpGruCwTAyLxoRBu48LB82fAtpq9y5oOTYtp6
	 3SfLKyW18vj3qwkz/oQ3N+HeTR+tl7dswzNdIA8lrlBiMrOorsp7GqqaEGu7gPka2jlLO
	 a8wrwV+Su4gINdQ6YbJxY3oKPZQNDZZKjuKHvtQ/gdaa9aPYerp1p5JtyklNZhTBfnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=os.amperecomputing.com;
	spf=pass smtp.mailfrom=os.amperecomputing.com;
	dkim=pass header.d=os.amperecomputing.com header.i=@os.amperecomputing.com header.a=rsa-sha256 header.s=selector2 header.b=rgLCCUIb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.113
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11020113.outbound.protection.outlook.com [52.101.56.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FBE606A31A;
	Thu, 10 Dec 2026 03:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28FBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=os.amperecomputing.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=os.amperecomputing.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=os.amperecomputing.com header.i=@os.amperecomputing.com header.a=rsa-sha256 header.s=selector2 header.b=rgLCCUIb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NufoYZpihO+1I45XlfwxkmreyGJ05+/V26cr1DqPEoJy12VnBnnKE1NooUHf9aK+52L9SVCwD17lufspcRP5FGdLSUyLPiuFecYjtkS/UhlQyxb4FXkzBo65nsyJH9kiqbwSsOLpfBGYQy1aHWXJ7uhQdj1IbrCpTycU0ewiTwv4WQd0zItsxpCTt1BbyzjBZerb7RCUqEcM+84edh8FENGpdsdDTWh3QQiZdVmvKqkYoANAlkJm4iMm1hIki43HRXWEfEf3H9aOwaDMLx3HWKUaViCssJgQelXeqZL5tpihN1Cnp629JKCJ6/K5PMBNnUx8/siBwMvO8aCzDDzn1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sUoWYvcUGr/Skb/Jvmtjzme5oqhuwltOQA78T9pUwIA=;
 b=nbwGyFyjObPJ9SM1OPT7HTQr5JXkzDvlHbzlOmIyJODuxL+liga5jNsnlyBOD1FR0emgMyTv6KnncmLnpO4HWpwPp5MhAJLXVzeK5RA3I8CpmvVvjZyMLajt/Jgkv020zmhNtF5ltmPpqc1YXrPST9GIZkZGI5492+CR7rc05wUm9NT07zrbMnSTgRt6jNCNOdRlOvNW8bVbAKJmQpWyHxtGDhXQHmnA4D13cWqkzHyfrbOdRqeBcBRxcq0q0X/GOELbKBoCxwfv4SlEPbk1rGvBKnrSuQ7sn6od2Qo2P02rX0QFR4TxENsc4BaIHmtuXTEkpPKJhRQ/IPEYbE9R+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=os.amperecomputing.com; dmarc=pass action=none
 header.from=os.amperecomputing.com; dkim=pass
 header.d=os.amperecomputing.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=os.amperecomputing.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sUoWYvcUGr/Skb/Jvmtjzme5oqhuwltOQA78T9pUwIA=;
 b=rgLCCUIbaGS+BPZ/qf0BCc2G9nj9utDlkGxKwePlr7QFXBNk7lc09ZlxiyY89O/vCtcm80eDLwwlDFIcdPJ4TIe2JsrK2T5Eyn4Nlj1X3AwU2u9nrZcFwSfGLbylvPh1xNEmzohM6C/TKSNbGlxBqFBG6t8aC3wkkcu1rgj1Mh8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=os.amperecomputing.com;
Received: from CH3PR01MB488663.prod.exchangelabs.com (2603:10b6:610:34b::13)
 by SN4PR01MB7455.prod.exchangelabs.com (2603:10b6:806:202::11) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.0; Thu, 10 Dec 2026 03:55:59 +0000
Received: from CH3PR01MB488663.prod.exchangelabs.com
 ([fe80::117d:9e02:c9e7:5973]) by CH3PR01MB488663.prod.exchangelabs.com
 ([fe80::117d:9e02:c9e7:5973%3]) with mapi id 15.21.0731.000; Thu, 10 Dec 2026
 03:55:59 +0000
Date: Wed, 9 Dec 2026 19:55:55 -0800 (PST)
From: Ilkka Koskinen <ilkka@os.amperecomputing.com>
To: Sylvain Chouleur <schouleur@snap.com>
cc: Robin Murphy <robin.murphy@arm.com>, Will Deacon <will@kernel.org>, 
    Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org, 
    linux-perf-users@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] perf/arm-cmn: Use at least 2 bits per XP coordinate in
 node IDs
In-Reply-To: <20261125-arm-cmn-xyidbits-v1-1-6f7bee891859@snap.com>
Message-ID: <0e7f45e0-3441-8a34-36c8-146355f56107@os.amperecomputing.com>
References: <20261125-arm-cmn-xyidbits-v1-1-6f7bee891859@snap.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed
X-ClientProxiedBy: CY5P221CA0195.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:930:4::13) To CH3PR01MB488663.prod.exchangelabs.com
 (2603:10b6:610:34b::13)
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
X-MS-TrafficTypeDiagnostic: CH3PR01MB488663:EE_|SN4PR01MB7455:EE_
X-MS-Office365-Filtering-Correlation-Id: d11c683d-c50c-46e2-9ec5-08df5671800f
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|11063799006|56012099006|18002099003|6133799003|3023799007|55112099003|22082099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|10067099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	GorxvuLWhf/O/qJ5CQFGUAIAy3XciBpmiokw9BMToaptr6c9qPPnrXwz5rMH7/cCMiZNfIHdLyODGZ/ugLx0O8zLcHSreE/Xm+ZC0mF1v8NMpBZJDoUaHWLOI/NzJrrrqJxdX9zHwpcwMwZh9ArWTPrA4fUw7WVuLQaInizEo06jE9pZjcIWrzLvicER+a3MOprU8aSKb0I7LQEoI0dOSETnLZYIao0ZHntUvLphiqH7xumAp5AmTqCoM+yhdTkzA6vn9Ji5//kjsd38uw5VZHRkOplu7xfN4Ln81ckZuKeFHe1W3Sfz8ZEoS7H2PZJ+6XVKopKFL2FKiWRbbP36Bsd6mv5lr+L5K++GvWq2HSkf8OlI+xamoXKt4YWH4xwB/oMmc6kyRX5KNdEekIwNINPTVgrMuHmObOlHsQ8Yunk+UeclEmhf3GTv89TOqOyag0iElLdiSMBKfcRaKttuzxyrMRtOwiPziJIdZvovy/WWQIgsA2Ij79kpMJ1q+EzP9DSMMDWLoBx2ToUQtJ0yvhRefyuHhTCXnK9IFeVkkGIworEbMMgQ4A8oI+Pp1K5hkwMaxmRC4rbOozw1Sz3EkloB9JbUwhLbnvEpOwuFz2vJGJOTHXNNT31073dkvmi64z3zgyz2yOYk6FM+AF/X3AmylRlDuIKyqzpPEQq5QgU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH3PR01MB488663.prod.exchangelabs.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(56012099006)(18002099003)(6133799003)(3023799007)(55112099003)(22082099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?A7c7DSBX9cnYEiCQ5pdZJXvFdLEGToqbjiUGTWt8rYsDDPTDpvHBVFlskZWN?=
 =?us-ascii?Q?A+ivSFaXWxEmRU7GMoyrgH3RUQlrreqj27p+X0D8rezlq8HOpCM4xnLD2dE7?=
 =?us-ascii?Q?4uhpxfHjOV/Y9cXTGz47VUkHHSM+xtmQUdf+VbWVSNgDUh69sOWpQdNZx9ot?=
 =?us-ascii?Q?k25E8U5QeKpkkopbb5K+ChnpPfms0FFXyYffrpjRciVUJaUIjA/NECg4v7Lz?=
 =?us-ascii?Q?PlbW0cSSFasgQb7wcKjHPbxwm3P30nmqjMNgdstvSPqaK3SGdlTFzXgLVAQu?=
 =?us-ascii?Q?pCegQv5vJvf62dDuYT1iYyJmJfyOQIkL7ZQ8JpIlcyixQFBzWFn4HoQJ3Vek?=
 =?us-ascii?Q?R1O94WPJxKx2KkEDXFV2aHOVn6TLssb46pvdRu3gfqIOvhVZ9lAFk3Aa1ty9?=
 =?us-ascii?Q?0x3II0cHwSpFd8cTaNK9/zU9LMeAJ6sdmBzqcW0B5KuqoZ+CDQ1ToVhVkA3p?=
 =?us-ascii?Q?0LHlVzr2hWkL89ZyOxD/O3qJup2f80+qmabymtQK517jL9SNzcFJg3Xrwiyc?=
 =?us-ascii?Q?b4tpTOmQgxpxOR2W8KgvQvb4wt8MOGxUyYYHqhswCdG+uSz9w45S9Rjwso43?=
 =?us-ascii?Q?hOeCksC8SCvmplufz99rxNl5FO0ZjQEclQn3wJX0ho0HV2/9imjY8wVGgZyh?=
 =?us-ascii?Q?mUk2rDXITzeoCfe0oEp8zN+vyOacb7Aqj6LXhwHWBbR98AfwlkC1tFEdJNwG?=
 =?us-ascii?Q?dA49Np1ptk9eW6Y0DboXLoLsWDdEHc9DVAxk/7NxxkDmtFDxnKLvKLLWdvc6?=
 =?us-ascii?Q?fQlk+jgRaYeEqYMBJNqQN44rOBslQ+yOryWPgmcg3la58+XVMliYWTUsnigZ?=
 =?us-ascii?Q?ak5SXNmIP0Hun1wdKU6JEBcRi2EkmThvijHs54a+G3sSzGRpkh/Onlp7igMg?=
 =?us-ascii?Q?NzFTnVSQqJfsLj5zcGGk7j8x5R03Iw594gOhq0slKX2KsI/JaIqg+M0f/bGD?=
 =?us-ascii?Q?YTlay6p9eTbbyb+r0Uktl65Q5yMqvbRi+4deMBOG3gnIkTcz8d1GeYpfHkWA?=
 =?us-ascii?Q?6epbJRnZEXeR/QEQhYm4qFpHjvtCome/lOOdi6A721pwowe2sgxMSP6zpU5X?=
 =?us-ascii?Q?HbyoQR9hDk0wJeXH7hHt5RqGSXtHMHmXqISBd1sOK5Ird2NCAWnyoO2cyCHQ?=
 =?us-ascii?Q?/bAVY0Fd+Ii/gpWyf0MmbXvbb2/Sab1zWhV0+6iDBV/p1GAEDXJmz09iGdod?=
 =?us-ascii?Q?cnAdcdm8Xs2vdVo9lOohdHUrBy84oBePDlOcyhn/IDlENc4XwzvpEq71eocD?=
 =?us-ascii?Q?dr1PR/gF+3L5oJc+kWRs6FNywH7ngDcVqpwhhD5h3wN9Os6GFIy2mJE1oNXM?=
 =?us-ascii?Q?1jGo0LHcuCmS/Gh0N9ve4oHs2/8wSu/q4DffONqO/QHMzcKU5//fa1OPMw0x?=
 =?us-ascii?Q?JbNbM3+hW0R2HTEk36sRU537KxZwTpTDiYITbz6DjoTTywAEHKIwg0FSALys?=
 =?us-ascii?Q?LJpV+G958umVMYFTEooy8XdCtSwbRad5sQoCO37E97vVj3coD9G2GuoctXkx?=
 =?us-ascii?Q?uY7Npk8duR48pBfSFLuCBNpv5TnR9J/gC6Xa+c0H7Ggtl/4CKwC76eJxGhJO?=
 =?us-ascii?Q?yFJ5Tv3RIigi4lIJUXpo477T0wyZNRDV28GboKjM9HvUY2DPn/GlfKSGUrcN?=
 =?us-ascii?Q?asUohUfXvhcHsHN3tKRQ8mGK67VGqeSPY/2wjd2nS8oDmLOACTW3YTJuAWrD?=
 =?us-ascii?Q?mZ1PJuJBuNx0fpfwH08S5tNcPs0hSQ6RFucPAmPbn+G/pePvGgLDhknTWfH4?=
 =?us-ascii?Q?mVUjcWG8lHUevJnofMHx0GYL2bozE7U=3D?=
X-OriginatorOrg: os.amperecomputing.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d11c683d-c50c-46e2-9ec5-08df5671800f
X-MS-Exchange-CrossTenant-AuthSource: CH3PR01MB488663.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 03:55:59.0658
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3bc2b170-fd94-476d-b0ce-4229bdc904a7
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p3Z+xQLwqnU3SKXCzBPHQNEgXTd2W2Ier2nQssH/Y3/d4KzflgDZ/GRnuWMLglsK3CsxikNEqWOynG7SXE2PEdYunyV1GRslTHKfTHyjbfmdT6cVGkDb9loZuWbHR+ul
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN4PR01MB7455


On Wed, 25 Nov 2026, Sylvain Chouleur via B4 Relay wrote:
> From: Sylvain Chouleur <schouleur@snap.com>
>
> The X and Y coordinates in a CMN/CI-700 node ID are encoded in 2 bits
> each for any mesh up to 4x4 (7-bit node IDs), and in 3 bits each for
> larger meshes (9-bit node IDs). The width does not shrink for smaller
> meshes: a 2x2 mesh still uses 2 bits per coordinate.
>
> arm_cmn_xyidbits() derives the width from the actual mesh dimensions,
> which yields 1 bit for a mesh with both dimensions <= 2. On such a
> mesh arm_cmn_node_to_xp() then decodes every device on the X=1 column
> into the wrong XP: X=1,Y=0 devices are attributed to XP (0,1), and
> X=1,Y=1 devices to an index past the end of the XP array. Their PMU
> events end up programmed into another XP's DTM, with the port/device
> select of the intended XP, so the counters silently read zero while
> the rest of the mesh works.
>
> Observed on a CI-700 r3 with a 2x2 mesh (part 0x43a), where the SBSX
> and HN-D nodes on the X=1 column never counted although the XP flit
> counters showed the traffic. Forcing a minimum of 2 coordinate bits
> matches the documented node ID format and makes all nodes count;
> the minimum had been there until the node ID refactor dropped it.
>
> Fixes: e79634b53e39 ("perf/arm-cmn: Refactor node ID handling. Again.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sylvain Chouleur <schouleur@snap.com>
> ---
> drivers/perf/arm-cmn.c | 3 ++-
> 1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/perf/arm-cmn.c b/drivers/perf/arm-cmn.c
> index 68a096c1fe6b..5f369c7a7a35 100644
> --- a/drivers/perf/arm-cmn.c
> +++ b/drivers/perf/arm-cmn.c
> @@ -406,7 +406,8 @@ struct arm_cmn_nodeid {
>
> static int arm_cmn_xyidbits(const struct arm_cmn *cmn)
> {
> -	return fls((cmn->mesh_x - 1) | (cmn->mesh_y - 1));
> +	/* Node IDs never use fewer than 2 bits per XP coordinate */
> +	return fls((cmn->mesh_x - 1) | (cmn->mesh_y - 1) | 2);
> }

Looks good to me,

Reviewed-by: Ilkka Koskinen <ilkka@os.amperecomputing.com>


>
> static struct arm_cmn_nodeid arm_cmn_nid(const struct arm_cmn_node *dn)
>
> ---
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> change-id: 20261125-arm-cmn-xyidbits-16076edf28a2
>
> Best regards,
> --
> Sylvain Chouleur <schouleur@snap.com>
>
>
>
>
