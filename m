Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288333;
	b=LR32OybNcObc65KGdxy/S416+geEmKA7RVOKzy5sEY5ujqHf+Zbb77FV2NS3b4bvlpfY
	 ZKLdTn+Q0djczMYr4OBAAjhDcR4rIWiBkItmAqwfNOnN47pm11VKGTgqNFlbcXsSrUXw+
	 uJmHNgAKtSTc7WlYHVdsxPhMgSFHke5NcXRWDqrORKUOFdrmQxu8E5HiBLqSrRNimlrTb
	 McCmMJwYXr5HsB9zEpIv1fQYD7XwhqkxcNUBZS1E0aoKfsDXrwC2qVuznmNBGMOFfhWze
	 tj2n0lUuM1bSyiXteFE7c1DRIONoNG4jl3BwOYRptVZYhJLoUMQ21USS6MSFumezAng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=drUT6fHnkGf67B3JpwaGk2GjngSnx/2/0bpLdvlYcA0=;
	b=zZEEZLXKXhJnJMJQ9x3dYOmTdR1izZZy0ntEq/Uexa9uWoowDyOt7+AXy6B8KRr3joKR
	 cB2P+ePlZHzuVcnaZm4xCZaaDOQdsuXAOM/bEM4TyXRA+Sej70cp8Pddyuv/VyIv81sEW
	 3HjmfIw8g8W56dGmGOlWf9DxO7pgNWBuLuLOSH7kyJ4xJNsezASReyDGe+RJM8yARd31v
	 mIXUjcmvF/UtlIre/cnCDJqsFLU3NXdQuv5RuVWnERwZE/TWpNFTifFEDNEZeiJDCQdqV
	 Dml5Ov5xVxK4eDlPDKKLzRH5DkQyUsbdLIxxfX4eNwHGtkNnZr7MHoFGuASJYVV5QEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RZ5SGRIk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BA5606A31F
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 22:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6BA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RZ5SGRIk
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55c7445cf85so97231cf.1
        for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 14:45:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288332; cv=none;
        d=google.com; s=arc-20260327;
        b=WgRnWn5QukOJ3kCd9c+wP/+5FKGxnzhRCaj5SBkVQBc8goD0r+Kf9qTGFYxXnPqKx9
         QaK7HVQhv5qWesDa9b3j99bvv5ASrLGNvnCGRBCQz/F61NT5mHkyVz0cy3ShEmFW7mjP
         btBGf6M8rkhph6xuhbKe0ApVQT2MYg2j7GJUYwbIeNC2xTi7maC4ngf+gGe1ri0eU1GF
         1ha1tVNI+Q+o+q5q13iwOxiyjl3vxwr0kyHBXFWMkII6oEFcJyqlwVrrjEvhNushckBz
         OvlzkH+OJtJvNQzE2MVPavfHdvN6EoIDe8E7bOP83bLmMnnDBOUuaj+AlHvTSMrI2GlS
         JqkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=drUT6fHnkGf67B3JpwaGk2GjngSnx/2/0bpLdvlYcA0=;
        fh=TB7HK75vBryiihv+5c6iEBG8014i00CjCcvwV0+cJ6c=;
        b=edAeTYsuuIWxgIQsIWBI8NvyCG0pGx3fj1PEURQnx8m+kIueC1VKqU4GrN+Vmh2s6z
         sgw3asiPb+YDCRBWSo9z71A5DhIcA5Lr5dSCzIMyzm8m+e2UcgxOGqK09x25moS8x4Yt
         A7Z6E6XNv5nUQMfo+cQ/85GmYKk9DRyIv35my2eUVOuHcdqDh66oARVQkZEILo1YJA34
         n1ybXckUkXb+fuCYt0BfgLd41Hj+TLmmzmbfc6C/DS5vw//fFs4mmW8v7L8tag7uTttX
         n0GkM1+PW1UoJC6lxG6z7CrwcfNV5vYrJjutowJPgbCkZ66WhcP0N+UnrJhWN2H+0AWh
         vmcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288332; x=1797893132; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=drUT6fHnkGf67B3JpwaGk2GjngSnx/2/0bpLdvlYcA0=;
        b=RZ5SGRIkpYhbll7ywPP0UgTDOvAJuU7W4WtsjGN9nWfqDfOSPQgJR45dc9ggIEWDrB
         b3TvwrjKApPPIIfV2XIKbm4vFu793tljv/X3XCahTDWCS5HGBN+9tXk6L1L03jY0dB3a
         I7AzG1dPhKbW3XmYLEo0oDfMhlFdYWtYgYBIGsv/RC942CfBsPyM26XtkXFo2XuMQ1qF
         zNJNeMejvLFBBTnvulrJ53OwUQ7OpNBMmUc7Aov6TSQeG6ObZKORulqkubqftq+GQgQz
         QY12/IIrOeVbP5s3uqDp8iKoFt0n8Ycs5MEKWcCx56XBOsUYdXE879v8GceHoKdWi3Be
         TfDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288332; x=1797893132;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drUT6fHnkGf67B3JpwaGk2GjngSnx/2/0bpLdvlYcA0=;
        b=DdCdOC3fMX4zQnQ0hAItBeZnlnh6hiIuVrhaA2jgKaDdX+YvJ12GgKw40VoZRyXP9i
         LSg9fwS8ijLEFx/mE6uZd0/Uz+kHGNBlb1JPmqkkpq+ZkAbVoZKpF03y7oF1ZJeBuHrm
         thi+xqV53hBR4q8ZdXbv3zMK+4KQ6AMsaN+mKdvZ1QHTvXw8OC9ASnTSRVnCp/1v+z1C
         sGrsX05h5/kYSr8aSnrY9tp9DVFtBBK8HV7TUoNqDZGDFlZGEFH1V+L8Zq04R6vCI6EH
         Sniz9kZBUKKJbVmc0s3ICaSe2lm2H9TWp+/avsWt+okNEE+KV5JjtXWkI0Vcx6+vsm16
         rU7Q==
X-Forwarded-Encrypted: i=1; AL+hErHDJ/UuhJnNY1iaaEjhl3MSR3Scdgby74EQ7Q8ZBQOxDCpmci88d4ULIZ3wmx7wtQ1+wmy/1gE18++eJARYNO15@vger.kernel.org
X-Gm-Message-State: APuU4Z9cDLKgWDRPKDnrT/7exI95OKMQDjblihllTBLLtlRP6RXJOQRA
	lkg7e8ZnRsXJYI/ETc5J+Few/J5Ep1SAXH0Bii/MndBmdY3U9uJCaRnUnSYfwN/83oVZqvVsJmU
	Q16JOAKl/8/AReRVtuZQj7ITLvQr4Nq1HGO7X/PpP
X-Gm-Gg: AZFdTZee9OBQgj8i8hLMim/gcWxJWpzfhRGuqJlI7NHjzKEAs30AiIQAkB19VMWYKg+
	9FOcawwG5OpA0w+ZLv+DElg9qCGxLZQ4k4RDLCLnp7T+BRhFUUWfiI1F8aNRQUi5BLiuNbEiuiH
	bc2YTFcAXm71S5pzS7T8H9hQ3HWPRth9yk5Apqdw0xrNsDuCM2aq+PIVM/W1GeguiqYYERQ0lcg
	W5GeGbsmeDB4V7uCI3r1sXN4tlFFprJb8JWr/V4cGZU3ZXI2F9MAGhPS9OtbTqBdcYTbvMZgXza
	rfQ4bQUmtHIgUqh1PcQYbXx9j3kBlrTTJLIS4gSdGIWUURSutIp9dysD+4kRkpdfj1L/nhgcDH3
	72HMvOesFqDsi/WMIBbJKhxrSsR3ApAqJUKC3XKlZQK8i9Fmr5I6GwJHlnuFeH6MICavNxguY7I
	35gEEweUuRn6moaw==
X-Received: by 2002:a05:622a:244b:b0:55e:ddf1:a6c0 with SMTP id
 d75a77b69052e-5602f41eb53mr3417931cf.30.1797288331247; Mon, 14 Dec 2026
 14:45:31 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204061123.2477233-1-irogers@google.com>
In-Reply-To: <20261204061123.2477233-1-irogers@google.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 14 Dec 2026 14:45:20 -0800
X-Gm-Features: Aa3M54qkaYAGgTXcer0zFGMhAi8H1nmIYmVjqsPxM7EI2_BE_kcmxtX2mHJIw-0
Message-ID: <CAP-5=fUdzQn1bkaM=Tn02A829F+Xu6WETT4pPhG7fVv-4FzHsA@mail.gmail.com>
Subject: Re: [PATCH v3] libperf evlist: Update group leader and nr_members in perf_evlist__remove()
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>
Cc: Jiri Olsa <jolsa@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:11=E2=80=AFPM Ian Rogers <irogers@google.com> wro=
te:
>
> perf_evlist__remove() deletes the evsel from evlist->entries via
> list_del_init() without updating group leadership or member counts:
>
> 1. If the removed evsel is a group leader, remaining members in the
>    evlist keep a dangling leader pointer to the detached evsel whose
>    list_head now points to itself. Subsequent group walks such as
>    for_each_group_evsel() in evsel__group_desc() then spin in an
>    infinite loop.
>
>    This can be triggered directly on hybrid x86 systems (for example,
>    with cpu_core on CPUs 0-15 and cpu_atom on CPUs 16-27):
>
>      $ perf stat -C 0 -e '{cycles,duration_time}' -- true
>
>    The parser regroups this into '{cpu_atom/cycles/,duration_time},
>    cpu_core/cycles/', __perf_evlist__propagate_maps() removes
>    cpu_atom/cycles/ because its CPU intersection with -C 0 is empty,
>    leaving duration_time->core.leader pointing to the removed
>    cpu_atom/cycles/, and evlist__check_cpu_maps() hangs forever in
>    evsel__group_desc().
>
> 2. If the removed evsel is a non-leader group member, its leader's
>    nr_members is never decremented, leaving stale group sizes.
>
> Update perf_evlist__remove() to dissolve the group (making each
> remaining member its own leader with nr_members =3D 0) when removing a
> group leader, decrement leader->nr_members when removing a non-leader
> member, and reset the removed evsel's leader and nr_members. Dissolving
> rather than promoting a remaining member avoids promoting a
> non-perf_event_open PMU event (such as duration_time or user_time in
> '{cycles,duration_time,task-clock}') to be the leader of kernel or
> software events, and avoids losing leader-only metadata such as
> group_name.
>
> Add unit tests in tools/lib/perf/tests/test-evlist.c covering direct
> removal and empty-CPU map propagation removal for both group leaders and
> group members.
>
> Fixes: f7e36d02d771 ("libperf: evlist: Fix --cpu argument on hybrid platf=
orm")
> Signed-off-by: Ian Rogers <irogers@google.com>

Ping.

Thanks,
Ian
