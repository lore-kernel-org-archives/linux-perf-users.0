Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797309587;
	b=Ptoo84E2oH9zmdN4MhyPaYqnmzRI5coq3B/we+i/VePFZtl8nKqqcYuZrON0lv6VUbmN
	 MADR6b/qnrb9js8uq6j8/ayhqL3RKZ5Vg8WkK1n9aOJbt/azTx4BtS0oKhBUMfSUjl92k
	 UCLsGTAA5xcw5a+4W2dbPVUwUj8uzsC5ir3G0IzFny5V92eazDEUpDkaNPckl3Tr5w1MO
	 Ctpv65HuPxHSrWh94e5tDpV7ELf+zftIhiVc/r/4PrpCMN9rUnaX88puKmqmglxwT5Mvu
	 2VHH0eBOKytpZXQJTtcNELDSnzyGmWzVPA6p5FzYeJBZ9ov9hNgvi9Jby5qFLIaczmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797309587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=uQHp0nvDprXSdnd10XzEts98sEht1zCpcqTT0XZivO4=;
	b=OdTUJC/9+arAqWRcwNaodAgbX0O2HHkUNHjnfe6MyKqzJ4iYmYWcNnTmLptkJ/ne8pV0
	 r15FKDS2hXwbwS0YBJcll2UUAlhzqjNb146jqvB307bXmoRxLo6fBye5eNQRvAfVi3i9f
	 vstCaaxWB4cp6D2w8Vz4PlapSeNtVzKjJ4QiSVSQD7opBgLH/IAXebQnbmbufBipzbIL2
	 IF0c35YTCUYTqfbVQe55D6tqv6xqkkw+pczkaIeCJMgcE2fsNYFkOZyQIO2Drcqba4OOb
	 C8ZRIwtpU9JWlhzMrcftRH8pa0KT3AsqWFCjITP/iUxush8PBqFDpORurkIcDhp/RNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZNbFv9i;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A601B606A326
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 04:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A601B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZNbFv9i
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so137272b3a.2
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 20:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797309586; x=1797914386; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uQHp0nvDprXSdnd10XzEts98sEht1zCpcqTT0XZivO4=;
        b=YZNbFv9iYw+/fkt8x/VcTUn//O4rzyu2vOz93d094bqNgk4dRDzOp9w1HqS/GCAaZ+
         0lnkgRAse328GmsHz1ha7J31Ez3q3w3e4HBKofXXWbk42qgJhFOtE2ENqXCBE5/HlAx6
         J5esxfobBHUhn9kfhy2xIhwFYmU7w5otDbPJ12FTSd1x3XdhyGaqlgzhihRqJBIkEEfd
         Bf5RN+eK/z3LVChIeMvs4R8oQWUgh+o3N+aPAQcbHjjf2DOYJmQu2pwfJjSmhsJIDL7n
         qqbIqKilGEyKOY7giy0gq8Zrf8ajO97PfhQxHex+eUnViZBE+s/ZF0hLQYldPNLk5oTk
         fYlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797309586; x=1797914386;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQHp0nvDprXSdnd10XzEts98sEht1zCpcqTT0XZivO4=;
        b=FAYjC0EijHfivXnP8Pel52d46+G3jFNmBlFkmcS3JI7r4ojnfIrbF+QEs3NvkeQcgI
         fLOFixUmmiZdFssiNY6WG/9XNUKUWVYw4RoFS6aLcraMe7jn20bAxBJvrWPRWxKTNkEw
         xgVXL+fBdPxud6a+JNOj5Xg3kTljvxiaUexM3eBPb/2J75k8K9eSqAark2Ji2BQMgTkP
         Sqrxy/Q9UJlBowiNiUWJUNMMCuUZ9sa4sdEWVclD6z5VmTwYmhNqrHKLu8Gqyc0GTWKs
         uzBDDhkgiNDiQ/0n1WQ/Qk1pKhehDve2z6rn29xpx4V80DVD5Kbi0y5xusONuHwx8EDJ
         IXGA==
X-Forwarded-Encrypted: i=1; AL+hErHJErV4Hu8qhecs/QX6H1cZyHRhz0QOzd1jppNlV2QxJaiNnHGstpfak9ByK5VSaGEBDmXp2lCOgla3Gp0Ol2iv@vger.kernel.org
X-Gm-Message-State: AB4q+uFZB1o64qI66KD+B8d/VpNsU/vpBrKPfe38HjdBE0eGuIhLvmVG
	0cWSc8K2TwfZdf8CH8elQqHpmk+/HAPp6id60BUnCmuXUkBPtRHrZlxV
X-Gm-Gg: AZFdTZc50DymFiGqEIqVgfLOkerQrifuGWltBIdlIH0wX5EyVFRcIIiU/f65um6in+9
	i7BriBVxKv7bV2+3XK6MFHMRE3UtR7BPeS7DkOrH6HKASNJDl6jLiMnxJJ+g3T4+SpKjWdLJ8xY
	fEroypejJrZVIVgRLk4VetYObjbpV/GRyXps2sQQT/CtyMe3zyhvZKapUFBE5zdCqnt7Z8uzk0O
	hyrUpO0+UNpE//wMiDZclBxtf0Uyg/t/7JdFePDPcUpMPA/BA1djJY5cAQM68p8efoX1oKw5o84
	075Q3WoOsHNMvsb5vOFWf+CRIf153YI6mG07hrnJac/UNba53AFUbJElx41tKtF8agfaeXUdFhc
	4N7d8AOmn89Uss2ZyaRZ9JZYsNgAcGvZ8hD+//y96xvWmcXryEl+FeOPCbuBmho8A9OLvbv/M/0
	bn33K+Ry0iFweHvDDh62IARGYqO3o7/icKsGuvcBrK4LzewATguySlcmrGFwOL+VWC0itx8YaHh
	cRmhIhFlL4C33NRL+CACtx00hdmEAEnWYTwPX0nHYXPywjuU3rYp2O6Gs1Qk87dLg+J/+aEfnpi
	VP2yugCLhoGrxkmd2qSyD0qbpTEWOHNueMiFRtGQdoeWx+sjakzdEcOsOxfPLDBNTs8AR7XvuPd
	B1OMp8/oSLPzlUYKgmHpGQJBlfJuVa7UhFQ4olHLsvwMQ4uA1AzIRZlrU
X-Received: by 2002:a05:6a00:2999:b0:8e3:dbd2:2b49 with SMTP id d2e1a72fcca58-8e9e6fe0192mr6212982b3a.8.1797309585779;
        Mon, 14 Dec 2026 20:39:45 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm529718b3a.2.2026.12.14.20.39.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 20:39:45 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 04:39:45 +0000
Message-Id: <DNL12OTQJ15E.27VM0UHT4XN7X@gmail.com>
Cc: "Peter Zijlstra" <peterz@infradead.org>, "Ingo Molnar"
 <mingo@redhat.com>, "Arnaldo Carvalho de Melo" <acme@kernel.org>, "Namhyung
 Kim" <namhyung@kernel.org>, "Mark Rutland" <mark.rutland@arm.com>,
 "Alexander Shishkin" <alexander.shishkin@linux.intel.com>, "Jiri Olsa"
 <jolsa@kernel.org>, "Ian Rogers" <irogers@google.com>, "Adrian Hunter"
 <adrian.hunter@intel.com>, <linux-kernel@vger.kernel.org>,
 <bpf@vger.kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>,
 "Yonghong Song" <yonghong.song@linux.dev>
Subject: Re: [PATCH] perf/core: drop oversized PERF_SAMPLE_RAW records
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Uphold Justice" <justiceupholdyqm@gmail.com>,
 <linux-perf-users@vger.kernel.org>
In-Reply-To: <CA+TLk-7HHEkMC1cb05PdU0cz+qaxKWZhk4WoNCgeCBFhHeiCzw@mail.gmail.com>
References: <CA+TLk-7HHEkMC1cb05PdU0cz+qaxKWZhk4WoNCgeCBFhHeiCzw@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 14, 2026 at 08:17 PM Uphold Justice <justiceupholdyqm@gmail.com> wrote:
> Reject raw records larger than PERF_MAX_TRACE_SIZE in the helper.

Nack. This breaks existing progs.

pw-bot: cr
