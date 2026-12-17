Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797538549;
	b=w5Cb7wT9FDRF+VGJiwXNKHOyC6EPANgE4I0RY1zK20ehnTUPlLC0NunIqihyHLRnnyO1
	 OE2vKjzuIl963Qj1V6Jil1SgFphA63k9WI1YHx9x02wxhflKgmEfaE170sZnEd3hGCHzV
	 yEAjhmLTX+mKlz6i89gjHhualRsUsbHphoZiKI8C2DCKFon+gJmiOpF/czZ68jvjZes5Q
	 w5sOe6mlYIkFfXrG+XrJfo/VCrkWu2O20GXDGLQy+Ma4pQs+8sB0EOOSORziJdhmR51wW
	 N8METTzEf+tPG7/EK2pKfztj8eSPdtdza2vI5+ZnCYF5vu39pXjT8425oliKC0uWpHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538549;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=tDw887gEGrGtIo0Er0qjKFS1XqfvkQGvGSVaWPjwOnU=;
	b=cqF8BfO3YY+RD9RY7wBpJ6f3SkfG9HBmkAuUagoElQcqlwZTxEPCpGlpg2aICK49FBMM
	 cMFVXDV3Ylu+09u7BFumSVa1hCbfalngdrvGKaBLC98aPPeIdJcfnOz/fVw6LK5G4gzvN
	 H/QvLXfn/SJuLpWBSMMB3hxgM9RoINVhdgX5N1XOIh5RZwjBqaHDJ9fV55fIxUGdCdOxl
	 tsLpCtbcw1EtuBUuWoyVSZ92sadhqiAF5a99Nru4QxcbCUDoufp8AJBngPD9YLt8ZcMjw
	 TbRwqhxD9fY18auETlJQYedO0YtEJC1+Lk5S5ujCHKzhJyTDpy+XXBG9Ir6tonpGlCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fit3SsCe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46249606A323;
	Thu, 17 Dec 2026 20:15:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fit3SsCe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797538549;
	b=MTYDmHP+f7N5JG9xxmQanVT17bO81id4Ai3fENvzBVJdeyjSA32mwOfU/fvs1TG1pfea
	 dfVkA5XpjOyCspgHo2H7vA6cdGYmnHLTsSEMwikkFcbFDN2lxmYujJFDFlqwa4tQSzHgP
	 7jCfcELBWHm0vDgl5tgy8s22nySIf/nKVd/ydowjBMqPjjdijIFgH7qRZ9sowVYl/G0+3
	 Bs7ciGVqEloLJW1CoBJypkL65a4na+BbIOov6cnEFVU179/0C0Pjof1dPnBBVbil9jTiJ
	 2QGYdDXGnXHZtk0b0+DLamD7i/wX+mVNSdMqgh1p9w1BvhM6gzUZafUbsrjMQMDJSyg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797538549;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=tDw887gEGrGtIo0Er0qjKFS1XqfvkQGvGSVaWPjwOnU=;
	b=sCEEma15oKc23AUlcBpwIL5ynPnB73CJn+HjRaGq4d0Fw8qDyyL1gu8DJPbqEewWmveO
	 Miv6IV2d/MDqBIbT4s7TOM9zkyW5pat1r3bJtLKYmimkW6eAKe/iDPo7/FgWlPyiQVDKP
	 bWHw0uDd8eaIsnQjmOyWBHFzlq7bgrVeJ+aWZSGbFlkU8BLCGhdNsILuyipJqaenUegWW
	 80oFaArtMYK/oGjBA89yEjpAxpHi11mFWsFcWYUI2TsHlGhR5u2KihTufZywTgd4qY+mB
	 0UhjruLEcrrh4GKHM4fVL8chGyw8HG3DVhat114YNQgi5EnxKq0n+HVAhHo2gitK5gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7D78F1F000D9;
	Thu, 17 Dec 2026 20:15:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538548;
	bh=tDw887gEGrGtIo0Er0qjKFS1XqfvkQGvGSVaWPjwOnU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Fit3SsCe5ESHmOSv2+lTfNmU+0gIdqbzblyfymL03mnjMYHHxvMKBgQXevSi7x4iG
	 ZKSmcZVcufKrbtaMQJ5K3Ba4MXlPFqWXXPS92f55Thly2Yg41U2jj8nv71wSs98in3
	 zvD2iEsMCCO8awlKGzWQZIyOesoe/tyY6xhoTa+kCH9bdyOH/ufmLQtdCwS5DeVYvN
	 hXfZaJ6Y0cJI2zdA6DxUs370FHEHJVJMZRv2kBmOpujuE1b9tRym3mj0wKMyU6iX9j
	 hYiNbLTc6gcqiJjzcEaLLmDHNXrj7Xqasqt0tJzUqjaxwbSN/XRHYlYlrtYgr4e5Xf
	 jPIUqDGumaW2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A3024127C;
	Thu, 17 Dec 2026 20:15:48 +0000 (UTC)
From: Jacob Lefkowitz via B4 Relay <devnull+jlefkowi.akamai.com@kernel.org>
Subject: [PATCH 0/3] perf jevents: Add Zen 4/5 DF PCIe & CXL BW metrics
Date: Thu, 17 Dec 2026 20:15:31 +0000
Message-Id: <20261217-b4-pcie-and-cxl-metrics-v1-0-8de65fab1d20@akamai.com>
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQrCMBBA4auUWXfAiZr+XKW4iJPRDrRpSEQKI
 Xc3uPwW7xXIklQyzF2BJF/NeoQG6jvg1YW3oPpmMBdjiWjC5w0jq6ALHvnccJdPUs7oRhrNndh
 fBwutjkleev7Py6PWH1X5vURpAAAA
X-Change-ID: 20261119-b4-pcie-and-cxl-metrics-a818251cd376
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
 mpelland@akamai.com, bchaney@akamai.com, jacoblefk@gmail.com, 
 Jacob Lefkowitz <jlefkowi@akamai.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1491;
 i=jlefkowi@akamai.com; h=from:subject:message-id;
 bh=bdPldvibRaTaECdY1rB0U+RZ7FTqOAA/o1DTCumea6E=;
 b=owEBbQKS/ZANAwAKAdLKfgzjwTS1AcsmYgBrJELxLu1nCDYWd6pQeSwwibdz35G/OLjBsbUTX
 5lNVVLMpSSJAjMEAAEKAB0WIQQKFmVpIhg7hFI7scTSyn4M48E0tQUCayRC8QAKCRDSyn4M48E0
 tQAkD/9QBtwDMCqKKeYfsNBG4tvE6WbyWo+6wOV1cobgE533nevNcMJ8sxWu4sAUq655mevR7UC
 dhlFySUaDzU1z4+vmkjT+zLGbswZ5iXLDGjqd3o4gbpsBDW0Vao+BveaRBE7NIgKlFqNq9oxYv7
 KiIXUTkswMa0rxtO5O9a7QtBA4m6WEFDysQiuNkKHr2hua+V614UkmrY/grZDIOlS0ocVBmhUGn
 H8VY9HRebIO9pvQLQ7yKeiv2PW/zqJCK2vWja+Be9IO3sXVppvRdnop1R0djuovvL/fid5xCNyy
 6k/hJ+skVwN6f1E8pFiqoIWyORZUSH2a7xQIjUg/hfhlDT4pJDuQmLvLB9Kyyx5BfAY2o2SbYt9
 XrDOKqGpUpwc6ytqDBx7LLukr/SrEfgOGFxKyrV+IvMofnBRbGsDIYCG9P0v4AxQxB49Gyb08cT
 1I23qzgqyDp4oJkfjqxWbzJZ/VVRsN4tCUoLrHKYQ/x9zKZVd0u5CuFN4bocGRMKJ0nnmJd5ORm
 0XgaL2nkWXSJwS8cE8q/T2QEPJfp59fLpp4T9XUxYtm/NtcGBbmOHVvb/fyrrVp3lfabiIJuv7m
 DlEExYQAhUKlP7ymp/Fbvb3LFP6pyPBbmhA0T0wTekg0FRXlYpc3uk1i9CqHdV7sewZL1+G+JTJ
 hDtRw5S0qVRi/ZQ==
X-Developer-Key: i=jlefkowi@akamai.com; a=openpgp;
 fpr=0A16656922183B84523BB1C4D2CA7E0CE3C134B5
X-Endpoint-Received: by B4 Relay for jlefkowi@akamai.com/default with
 auth_id=1357
X-Original-From: Jacob Lefkowitz <jlefkowi@akamai.com>
Reply-To: jlefkowi@akamai.com

Adds Data Fabric based bandwidth metrics for Amd Zen 4 and Zen 5 to
amd_metrics.py as well as the required CXL events to data-fabric.json on
Zen 5 processors.

This patch series is split up into three patches:

1. perf jevents: add Zen 4/5 PCIe DMA bandwidth metrics
- reads are device reads from host memory
- writes are device writes into host memory
- each direction is reported in total
- only Zen 4 splits the local and remote reads as Zen 5 has combined
  local_or_remote events, which are used to help reduce multiplexing

2. perf jevents: add Zen 5 data fabric CXL bandwidth events
- adds local_or_remote (combined) read|write data bandwidth events for
  CXL link 0-3, corresponding to Coherent Station CS12-15

3. perf jevents: add Zen 5 CXL metrics
- adds cxl link read total, write total, and total bandwidth across all
  four links to Zen 5 processors

Signed-off-by: Jacob Lefkowitz <jlefkowi@akamai.com>
---
Jacob Lefkowitz (3):
      perf jevents: add Zen 4/5 PCIe DMA BW metrics
      perf jevents: add Zen 5 data fabric CXL BW events
      perf jevents: add Zen 5 CXL BW metrics

 tools/perf/pmu-events/amd_metrics.py               | 157 +++++++++++++++++++++
 .../pmu-events/arch/x86/amdzen5/data-fabric.json   |  64 +++++++++
 2 files changed, 221 insertions(+)
---
base-commit: b7ff10b9ddec8da75304c40fe4abf1ee4f9f0a43
change-id: 20261119-b4-pcie-and-cxl-metrics-a818251cd376

Best regards,
-- 
Jacob Lefkowitz <jlefkowi@akamai.com>


