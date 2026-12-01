Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147332;
	b=HbGv1e5oHJnrZk8v6U9hHrpyfoOfLDF6ktAWyQcg/rexR1YfHuHGtzu8kqjdWAyovE0A
	 E6xb+1suLoOLYhhGUih1XoibzzCy67VbjRVTYSL1amBN+CVEcsaquqnk5M1srrgZfiyK5
	 IuVlXPA62rC76YmAlXxNEnodabZGdCH3P36YZpfXFBpA0EiRPicG+DRoECB7A11iBK++3
	 /us1qFHkjXZezGqAovffYc5/zW1DIb8F/oA/MvIVM7hLiP4MIfkU+Ux30iEoHb0+S2I3w
	 wrY3mJQdv1Od7uTe8FJPhJ8tgXP/5/NZ/DJK7pta1QyeXiMxfpvLzMSKO06+yBywyiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147332;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=XyMhawIQMiNi/KUM1p/U8kVhMRfb1TMPKV4YJ52V8Ls=;
	b=Vutut5pKYWEH/sEL31aDfOQThGmnylkPidZVGqo4exmrmwaQQOssar8T1737624OYK3D
	 TQzXbzrfX1VKJRAabzeNnvLkFM3mzagpu37VWX+wjUzYgSRK3MzKPFvM/tR98cjiwADRQ
	 NKSyG8FIQqEoJb5VJvdnLfi26ej0tWj166880DjtmqgYIihmP9AhCgtQIzUYFcq60AZqn
	 J1Of2NtRylghN9sl4DMs1erPT+JL2Fl81V2k96uC4SQbdhGcgjyjxBjs0P2jMAUJOM94p
	 PqwbWZWtVxpbVCvCTUKZ0XEgh7OrCMRXC8n+XNIL/n5xCbN1sM4JXrmtMlOxllumkyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRaTNQwL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A38D5606A32C;
	Tue,  1 Dec 2026 17:48:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRaTNQwL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17D161F0089A;
	Tue,  1 Dec 2026 17:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796147332;
	bh=XyMhawIQMiNi/KUM1p/U8kVhMRfb1TMPKV4YJ52V8Ls=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=VRaTNQwLAGjfblRCsLYkqbDJWnqHLwinDwzlAVcZJuVg5832vvpmJst1Qi2FeBR3l
	 KUt9EgVuH7ywuc51/X6fVHJPmIzfgmUVowuFUA5AGGvl3jqK8yH2GQjMAaBoe/HETG
	 AytN9mjC8/fkO1Z3gIYRNN0iitCcE49V0b6QZmCEr2+ipbVlyuNmWpjfH/V4PVQQrH
	 GSheJw+DIUnJNAxxQoGUd8EyHtsSzCG9u5xXGsNWUQtbxDuzUS62qDipWQnZHMcEai
	 CL7cEsdWi3pN1cqH5n3/SdeFbRNukqISEANv5T64rG07ux9lROV672Jtof/wom2INZ
	 Jh17Gbi9YSO+Q==
From: Namhyung Kim <namhyung@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
 Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, 
 Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 Ravi Bangoria <ravi.bangoria@linux.ibm.com>, 
 Mukesh Ojha <quic_mojha@quicinc.com>, 
 Mamatha Inamdar <mamatha4@linux.vnet.ibm.com>, Leo Yan <leo.yan@arm.com>, 
 James Clark <james.clark@linaro.org>
Cc: Arnaldo Carvalho de Melo <acme@redhat.com>, 
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261125-james-perf-kvm-live-file-v1-0-946f478ce2a1@linaro.org>
References: <20261125-james-perf-kvm-live-file-v1-0-946f478ce2a1@linaro.org>
Subject: Re: [PATCH 0/2] perf kvm: Don't create an empty perf.data in live
 mode
Message-Id: <179614733206.2217980.10023303688569170370.b4-ty@b4>
Date: Tue, 01 Dec 2026 09:48:52 -0800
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
X-Mailer: b4 0.15.2

On Wed, 25 Nov 2026 15:12:13 +0000, James Clark wrote:
> Running the perf tests drops an empty perf.data file in the cwd which
> gets in the way sometimes, especially when the tests are run as root.
> 
> Fix an existing error path bug to appease Sashiko, then fix the empty
> data file.
> 
> Assisted by Claude Opus 5.5.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


