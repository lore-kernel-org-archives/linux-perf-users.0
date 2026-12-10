Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921061;
	b=onjlM5jNsOYQ7klAssu/0JKxfU5LbrbAKaLxLrh58koJelEN0mqZ6FKeMGLhrN/9Yeyr
	 FcjhISv3HVYoUPNLDkqAV+6fbFSfIS/HpFFMzEhXTPzg56V+y2ENCIcknWiJvUWqdRKEw
	 sPJgerQsJ3qG+OUH1Du9P9+8svzXiCX/kfaG8h7Cte7KevmsxqTWF0mW7AJFh/bIjfbyK
	 BsemF2Fg6Lp6gKrmLz2hTn6dNDTMOf3s/AD2pDLj/P/pJ7E0NUqQ2ijYLTVArfQh1hIcF
	 yDR7Xmg4TEzRioUMthiNIyf8d4btjwefpP2/K+cZszuhjQTs1QKgMvv5mW4OnyIKu1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921061;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q5Mhp/dVZ4btX6dvx8IkSmBmkqQ/i5e7rFnQkOkz1nE=;
	b=vPJLNHZwOJx9pKZVMIwcUAjgw6KVkXbvCVjayypyfORnJKXphv5ZdWMQnJ3KD9AFLs0r
	 5INsDB35Rg2UsN7d+HK2BKLY9KPjGZtHOvbrqvVMjXZN0cUAL1Yk3dIZbNbKv8HRVl7Km
	 chUnMLMz1JneAHE61RV/wnb78MwX4NSzNh8LrXLc5Vcc1ggRhFXyQsRepUyQqRgS4u+6t
	 kO0x76kPC33ZooliGcP/mK8ztWU/MWbGzL2M1Pq+aqZbJj0BCE2gr8VoCDMywDr4miWEb
	 pdUkuav20WFPRrZuRzrktDl/ag8o2QfX+wyuIR5xluTzi74SdHUrmvD4jKEXmd/LxTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1TyUI9o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F91606A329
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 16:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h1TyUI9o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82E6E1F00A11;
	Thu, 10 Dec 2026 16:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921061;
	bh=Q5Mhp/dVZ4btX6dvx8IkSmBmkqQ/i5e7rFnQkOkz1nE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h1TyUI9ocWxUS43ucICPBtZuyczzQEmjsIMw0aAiVO/F97BxuwyF2SDeizruKYn74
	 GhsdBeGdAmR7GhqttgzkZZ6ObKwViKM3hXZo9cIlUwnPZGJ/PyC0MZLFhD3i5D9Xxn
	 9YxAesa7J+aDOvVzrYDV6KnTrCTqQfMsk0+hqprOMVqqGohn9hLxrhmsGfAWS6fZZ1
	 hp+H5sRqNz8DZWbl9hye2hdbkxXr/XQukDoBQa+q6ZnFSbhpjmkvIUdPau6LtGNRBr
	 4UBPia1qVfG+8Ve4vv4fhWXnhZRN6Wl3yzRlyTK/nDCOHSSyeGP95QMj/zEeFyiUC3
	 GH7gcm76r9NBw==
Message-ID: <sashiko-outbox-261653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 24/35] perf cs-etm: Rename tidq variables to tidc
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Clark" <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210-james-coresight-jit-v2-24-981dc795deb0@linaro.org>
References: <20261210-james-coresight-jit-v2-0-981dc795deb0@linaro.org>
 <20261210-james-coresight-jit-v2-24-981dc795deb0@linaro.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:44:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf cs-etm: incomplete rename of queue to tidc in
  cs-etm-decoder.c
--

commit 0b365867b2fa7800411538affd8548c586948612
Author: James Clark <james.clark@linaro.org>

perf cs-etm: Rename tidq variables to tidc

This commit renames tidq and packet_queue variables that point to
struct cs_etm_traceid_ctxt to tidc across cs-etm.c and cs-etm-decoder.

> diff --git a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c b/tools/perf=
/util/cs-etm-decoder/cs-etm-decoder.c
> index 788ae5e0e2a77..fba45795b63ad 100644
> --- a/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c
> +++ b/tools/perf/util/cs-etm-decoder/cs-etm-decoder.c

[ ... ]

> @@ -505,23 +505,23 @@ static ocsd_datapath_resp_t cs_etm_decoder__gen_tra=
ce_elem_printer(
>  	    type =3D=3D OCSD_GEN_TRC_ELEM_NO_SYNC ||
>  	    type =3D=3D OCSD_GEN_TRC_ELEM_TRACE_ON ||
>  	    type =3D=3D OCSD_GEN_TRC_ELEM_ADDR_NACC)
> -		resp =3D cs_etm_decoder__buffer_discontinuity(etmq, packet_queue,
> +		resp =3D cs_etm_decoder__buffer_discontinuity(etmq, tidc,
>  							    elem, trace_chan_id);
>  	else if (type =3D=3D OCSD_GEN_TRC_ELEM_INSTR_RANGE)
> -		resp =3D cs_etm_decoder__buffer_range(etmq, packet_queue, elem,
> +		resp =3D cs_etm_decoder__buffer_range(etmq, tidc, elem,
>  						    trace_chan_id);
>  	else if (type =3D=3D OCSD_GEN_TRC_ELEM_EXCEPTION)
> -		resp =3D cs_etm_decoder__buffer_exception(etmq, packet_queue, elem,
> +		resp =3D cs_etm_decoder__buffer_exception(etmq, tidc, elem,
>  							trace_chan_id);
>  	else if (type =3D=3D OCSD_GEN_TRC_ELEM_EXCEPTION_RET)
> -		resp =3D cs_etm_decoder__buffer_exception_ret(etmq, packet_queue,
> +		resp =3D cs_etm_decoder__buffer_exception_ret(etmq, tidc,
>  							    elem, trace_chan_id);

[Severity: Low]
Should the struct cs_etm_traceid_ctxt * parameter in
cs_etm_decoder__buffer_discontinuity(), cs_etm_decoder__buffer_exception(),
and cs_etm_decoder__buffer_exception_ret() also be renamed from queue to
tidc?  Those three helpers still use the old queue parameter name while the
other helpers in this file were renamed to tidc.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-james-core=
sight-jit-v2-0-981dc795deb0@linaro.org?part=3D24
