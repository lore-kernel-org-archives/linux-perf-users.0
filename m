Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796206086;
	b=H7LY0788/RWHzy+yXeNcN+YHKNZEB7eapmLpdVeMbYJNSfJV8YPxNh2wXTmJqxmzalzW
	 GK99AuzGBz90Qp2zWpEclMb04ijbzDqrB7oDSbWbod0eZN8GlJyCWNTGLMvezhOWHbUNW
	 iwGn7rE4TXzzu2CVqYbAL3O7fDbTsZIrb6pXgnECugT6gxClWBnkqzXxjPELCGaZLr7YW
	 ZXwF7lr4rdUVTFZKwwckKf6eTJRCTvKtjgUhE8l5LDD0hououfUoh57ewpRMC6sqngbiW
	 dZDaOZF0+MTFIH2ick6B5RzNXP7nkMEH+/4sZdbygEnXK5AzeWF+hLWVxWz0xCS3MNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206086;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=moKJX72d9v3gSYMOSwjIfhvlPBs12hpQI+PO+CPLSaU=;
	b=Q69wrlNRaRNlFGWsgbUSZsSlhWx+Gn6u8TSRo20BqZT4vdlrElj/tcLVyT62EP6VBOk9
	 6eZnuZvuRxM3GbHfPpr/vpq0fmdUF4+3vCw5Zk3xHB8g5Frm5saN+/StuJrejJoDjDjth
	 w/Uw9QOnv9dwOyjhE5RMKSUS63UxZfWEb1DbtGjSBY1flbUtZMeFMz2oXeRiAr6J2Ldl2
	 2bwj/pE8qREsGb4guxvgb0bU49jLS2AnmEVsIBJkhzYhENuVi4AXrTaCCsHLIdrCPJlY4
	 tAMR35+B0m0vKDMWeCLpfbsHN5JPG40jWZ0/0Zqm1Y3XU4WqoumBXW+onF0LgNgc4EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MOKB6Wrz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.71
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011071.outbound.protection.outlook.com [52.101.70.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084E560A3803
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 10:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 084E560A3803
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=MOKB6Wrz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tbZb85eAAqutpyUIg7aI9cp5xsu4tzTfkkRG45zJSGB45c7Av5Jo9p9XJV9rG+ZT2xhwzXaCsTmIK9CBItBwqfewyPfDEURcjXUmG6w2+gprZWM9zCNpH4WNKk4PVrQ2IukqvFNeQK1ZPpldRI5YRScs9i7rGM0v5jByScLrkGMBSxCPtyN5HA0zWOWF2r7dsrvKO6IlQsEJIu9gzAiPU2Coyp93KUJaK6empfWriOiENBZf84zabwnKXiTxI/zRYxuDfbIEMFR+GeXw5Fi+r90Yldy/usJGK/agVTRwQ7ca8dLr3R4NWZYS6Hp9dRy8Ec8kw1Gv1gK+UehzdO0emg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=moKJX72d9v3gSYMOSwjIfhvlPBs12hpQI+PO+CPLSaU=;
 b=dh8yaKYKRizTp1ABZaqLRs+HnlyzzUdWRZKggT521SVGVX+MARXX2AD/QEoqdXQn0QFaRTTtnDvdtyAHh9axNVFTghrSs2tWrbEAMkrmO6YvbYtUk9T1gxenqZFXGlB+jnp0Nc4T6heK2p2Xskv/7GTrVBUq8XiAydiWSSqB3Dp/Es6aJyAXiF081J9yY5dxn+J2STKhKHb8bX8F6TYbQSyPSbEJLiWKU2D/icEuChk85iQ34Z65/Qaddzyx67kaRCVmdR/gfw/5EwvgpLXyItnFgjPjMxjEZ817KMkb+jpS4+7LtSbhPES1sz2Hd3zAgUM8YRbh2GDKP32ktE46Bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=moKJX72d9v3gSYMOSwjIfhvlPBs12hpQI+PO+CPLSaU=;
 b=MOKB6WrzV8G+GU6lmtBYyitkcRG14i8zOKVorH04aqJSTnDoiVMmvYPsCfUsx5Kn/phJuVqzLtVKQ5IiMjh7N8fVuSORvGhlvU1JWfMnXywYJAPhMspau7Zsj2axrWXIJH1CCV9VvS1JGLgLowEeYmXA1fIvjYkJJFt0EUoCENbqj2uxRpU/A0+XLPm7Ky0xMV6YnxpbRlEni/scU6LroG/9shAZCyPQbywdvf5c5BTAEWm1JfGepx1hb+mHfa9S5vSgFNsHplSUfI/Jwx3ciHuegm55Fa3pS30W2iWoaXiZw8xtDEK5/+LNst/BZmVeGYGWeBBULJIWsbg4Fwl39g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com (2603:10a6:102:2b4::21)
 by AMBPR04MB347430.eurprd04.prod.outlook.com (2603:10a6:20b:7ae::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:08:02 +0000
Received: from PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d]) by PAXPR04MB9422.eurprd04.prod.outlook.com
 ([fe80::54e:28bf:aa85:d25d%3]) with mapi id 15.21.0662.012; Wed, 2 Dec 2026
 10:08:02 +0000
From: Xu Yang <xu.yang_2@oss.nxp.com>
To: Frank.li@nxp.com,
	will@kernel.org,
	mark.rutland@arm.com
Cc: s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	imx@lists.linux.dev
Subject: [PATCH v2] perf: imx9_perf: correct event IDs for counters 9 and 10
Date: Wed,  2 Dec 2026 18:13:09 +0800
Message-Id: <20261202101309.3362388-1-xu.yang_2@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR06CA0009.apcprd06.prod.outlook.com
 (2603:1096:4:186::17) To PAXPR04MB9422.eurprd04.prod.outlook.com
 (2603:10a6:102:2b4::21)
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB9422:EE_|AMBPR04MB347430:EE_
X-MS-Office365-Filtering-Correlation-Id: be41e979-7297-4972-700c-08df505c266d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|23010399003|1800799024|376014|11063799006|261009223027099003|18002099003|56012099006|10067099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	pHrguTODut+Ox4U9q9sUyA85xvJkF+YoKAApfZ+7YHwTXzZcOROPDMQp4J7pmH1P0LGLBln9tPvHgg/Dwtx3sEism05KdjETtgdKTwf8lIRczHyhVPGWKYPBhemz1KnaGzzgprvWi+gVLwkBXG9dI9qS5IBVb52UAUoKunf3w75Zc4mRu+BlJA3B4sVFNonuQNlrgcXAc2rwcNUmtb9mNEbpxXyuu1VI8PVMK849ZkYTiCDJMUwtWwy3ACTEtIWEY191cb20Qa0aw603mAE8Wx/7mgx8wKCPRD8vXv2D/SyKpK215YNNe3JXXTUwy9rElvNVTEgT2IRoAVepd+gYE98VwOLv7uwPf9PXTYSSVv1JQjSCZ/BXBXlTeubebYXblRYpieNPpOwSsTRjI2uNx2cMVUveCmOZl6NNImcWXA6UQC7CccS/HVPuLdbIuPTZFqrVtRxVax2xdnEIJPnBi6k35PoI3XLPpeGkjRso0kcGDADZ50LlknmBM7d0p1FP/fRtSmA7/w61WqG5Fh2pYJ5p1Cvi7MZs2J/UpXyZGH//FtmnPWe531606oALZhuia9P4FIM3aS6B7ZE++ETNDw7TVjG24OaTHr7DFsL7kJgR7v9zpxyeFfSiBHf+XKWyNtIashGaS7I0gzxgBq7XuCbas7UZnJ7qb7cxK986Dho=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PAXPR04MB9422.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?eLlPO6qBGWjLHOenIdIRtKsL3hTMO/c5sHrJolSCGM2XB7B3BFUtgo8HDuHB?=
 =?us-ascii?Q?I9kd/pwqZZ2Bi0uKjrwCSp/ciyTTrcvsNDSLp0ggPQnIbb+LIreipBwsp6or?=
 =?us-ascii?Q?VKw9dBsWHRDxAmFFfJmT1RhuE7lKpK6dyrMNiPrYQDDy57hvAGzdDtgmoK86?=
 =?us-ascii?Q?XoFOG+W3fZOG4Q6wpbKCYXQBeSb1ewUEVh+XBuDZX3cKpokGr0ctCFF6Sm8M?=
 =?us-ascii?Q?DNAFgIneVADNbWUbUT636EMX3Uj58UsUu+MMK4H5VmEJ2LrLJrIu28j5M8bS?=
 =?us-ascii?Q?y3PMVYywI4Rpi3PdgvhzeiOyPX1/KfOiyr/oY5OoyaIY5G/2s5+Z3J58ehqj?=
 =?us-ascii?Q?OFwV1wVBLFXYoZH3TREXs9oMoecOdHHiS5HPIERfRUDRnqz+w0Lw7ZgYJR4l?=
 =?us-ascii?Q?GHjUhQEtSozx0jMkAFu1nBbzMOezwgni8EV6KOeOJy5SmeJ3JhcxnjnpvO2P?=
 =?us-ascii?Q?GWwTb4wdYnj3UOxtL5Pec2vXWma4foXSvmIZd3Hi7SIQBZEwuyhgFzaNdQAD?=
 =?us-ascii?Q?maoe0DNZKVcQdSwBH6gnD9Ehb/ReejNJX5MSEMsJqUB1+q+JFQM27WsaHZzr?=
 =?us-ascii?Q?pfPxAfetQq2xFH41sqGQnEuKhL8/RGAlCyg+uFAvo3gGn+0XFbO/LSal/KGK?=
 =?us-ascii?Q?E7Fp01we6M9R+XK0kfLXjrFfAe+b026wy2ml+pNkrQiHMuspGHXdqo1ZHHO/?=
 =?us-ascii?Q?jJJnl7kfzaaLJsR4kFiFyiH+OzmaRSIfPJhZGU2XvkUYl8gXieAAyCjLKXUL?=
 =?us-ascii?Q?m6sba8pOyES9+dlW8Y5U0R2CKD26uAoS/wxwjvd6V5E0pohZLf1Uvc8wJo7J?=
 =?us-ascii?Q?V5DWGSqojMa1Z0K6eScLQIeCHIrRDvDVaOyOwEwoiqCYs4BDWfgpjqTQp0W9?=
 =?us-ascii?Q?hGTnouJaGxo8NRwcbVR58Bsu8HzjIWyHDCEuYMQeOgDz082d9iYKfJjFlRev?=
 =?us-ascii?Q?d36Kr8GWydLtWP1AT9Vxnep7XXwBpj2IIJBNPxYQrsuJ2v7EL/aAmEw3xC/S?=
 =?us-ascii?Q?LkcoNP8qb6Du8cYlC5LQrCta/eZ0665s0/H+jlxmPML/2JJduHLt7vGygYYD?=
 =?us-ascii?Q?KBCRlPu0L6TBeLxJPWxGOjd6/xCIwEHKGh4Lq6KOlW/1mFpUjr4z0lRB6vOZ?=
 =?us-ascii?Q?7Pr9UhytYbHG8GVOWI3rwc4taJeUreIQtznaidwNIYIqBEOQ29iVq/uJvldx?=
 =?us-ascii?Q?VGcF27uV/1keffwNf7/k4rpiN3LqkxAYBN3/jgZdHo7mj+u6QGrqbbmMmjQJ?=
 =?us-ascii?Q?bIz/B9F79vDCCvF3VMfv7tKZZT5NsMyK+t8yxQcsLUivIMo/y/MNSQGSBr2K?=
 =?us-ascii?Q?CtLG2LiQN1yUYSTa8MER6qyBIZDmZOHM5HRMkV20RsN1gsg/P2RFmrgupzNp?=
 =?us-ascii?Q?zCZ6QbY3/m8zcCRmIqkOgDlvUtk1fV4P+rcMcT2TOJkTCuX9Kd2xZcmzVpby?=
 =?us-ascii?Q?87Gpcx/gRya35htKTimnEnJi23HvKD8iJ9WUFYdN5lwg8ZIMXVZWB86sIGOO?=
 =?us-ascii?Q?UqTW7eBfY4fpcl7BrL47sA3VedM34UZdtrPY/DnACIr7mngvHFmwv467L4TB?=
 =?us-ascii?Q?UciFyhztdJ8ZZDmN+oZ6m2KmX7UcSe++CqeVPF5EdXNXRTknnmqytS20cIiY?=
 =?us-ascii?Q?3gV/R3Lzu5EZ1prSKNQj6Hi0ah6vmuAczafmngHyfv+CYg/NDhWw2rxzFImV?=
 =?us-ascii?Q?XpT4SJ1mVS3Yn/VCvRr2bet8h9PMpxt9RUj909L2kDZu8cMihbNX+9gnM4Sn?=
 =?us-ascii?Q?OijJZAZwm7+CUErp/CaxGFmv58QkuCrjfzvznNoe6P2clbDR1Qqy?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be41e979-7297-4972-700c-08df505c266d
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB9422.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:08:02.5187
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4b4QZyH1PlxUarAo3cEX46Yw1NEESfrP07lyRTJPDJsMQb7NYkUX6SEZJP/c0qtpQwXsUZmATaxAG0m17lkOmHqIVsji7DED/dxNv+lJyJahgWEmA/Av2vFKwwIpj8NU
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB347430

From: Xu Yang <xu.yang_2@nxp.com>

The event IDs of several events for counters 9 and 10 were derived from
an earlier RM revision that contained incorrect values.

Update the driver to use the corrected event IDs from the latest i.MX93
and i.MX95 RM Rev 7.0.

Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 SoC DDRC PMU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Xu Yang <xu.yang_2@nxp.com>

---
Changes in v2:
 - add RM version info
---
 drivers/perf/fsl_imx9_ddr_perf.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/perf/fsl_imx9_ddr_perf.c b/drivers/perf/fsl_imx9_ddr_perf.c
index a3d9287fc774..fae0e5ca24fa 100644
--- a/drivers/perf/fsl_imx9_ddr_perf.c
+++ b/drivers/perf/fsl_imx9_ddr_perf.c
@@ -313,12 +313,12 @@ static struct attribute *ddr_perf_events_attrs[] = {
 	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_1_4_full, ID(8, 65)),
 
 	/* counter9 specific events */
-	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_ld_wrq1, ID(9, 65)),
-	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_3_4_full, ID(9, 66)),
+	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_ld_wrq1, ID(9, 64)),
+	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_3_4_full, ID(9, 65)),
 
 	/* counter10 specific events */
-	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_misc_mrk, ID(10, 65)),
-	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_ld_rdq0, ID(10, 66)),
+	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_misc_mrk, ID(10, 64)),
+	IMX9_DDR_PMU_EVENT_ATTR(eddrtq_pmon_ld_rdq0, ID(10, 65)),
 	NULL,
 };
 
-- 
2.34.1

