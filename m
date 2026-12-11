Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991696;
	b=vhUm3mK2hNInH7m3T1y1Aoi9QmlJGNPW+4Ac3eeqxOKmXV/A014/U6Gbsg084a9CHtMu
	 9PndKaAMDnG4QM6vAqClP6YNIA33RvFQcDy5RmzajkmgzscmeOg39V+s/BEKs4e/8CXX9
	 vl9isr3JsPieq4beTffSjyQuzuk/6Ao+bcyJTAzW7WCslpbKy0MdfZAMNghjX9ZQW6bRZ
	 CdqvUqqoIZ5ucWFTcMfhIVhA+/C30w8mtEiOSVMpspMoApPQk3rOHRz20XRYMqCeXMW9d
	 66EPXNj5TE/IDDDM5n5ZIY+TtupX1a1jp1H9UrKsGIvA5CG1FvzO5GyqRK+RNmRyZ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dEC+FjW8YgJ2KgURnFaC47cXuoHJYq32YWOuOA1z0mg=;
	b=JqzGY0R259M4uAxG4GJiLbl3gfpS89JQCAVfhiyDbSkyJpq8I9NPHqy6MJwXwcTCBIRY
	 QySA18/8GaeVAefu0EKyARftyb4ANlJfCg5ptYAo21AGWQO0E8EKWYkzl+n2gBsqWjvX/
	 ogU/NwycovnfgVbCAtuSDhdd0R0hzyYYxNl8R1Ik3WfwfDnpBihuZAFAtcwtzUM9hA5Xx
	 UnnX899CoVRPLf2Y2YR078tkWzR0GtuLOsY18mIO/mSrY8w7XiY1/vBqXiWehIvxAUeif
	 3BBNSQ/hP2Qzpxo7qa1m5C/Tk0Cl7HS+Tp1DDZTFeVFEfHjz7Q0LjEc3pgHG1BsLqIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWE3WnE1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A377606A32F;
	Fri, 11 Dec 2026 12:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWE3WnE1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0C911F0093B;
	Fri, 11 Dec 2026 12:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991696;
	bh=dEC+FjW8YgJ2KgURnFaC47cXuoHJYq32YWOuOA1z0mg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fWE3WnE1dxIS6uqRJmMRuBnT4wiMw4AIouIWDbs5PEYFYbIEmJG6iewFF5znWVrYj
	 KlY6dMQCZqYATroCx9FNn6rZK8n5RkuAvzWx7KfZK+mJ76IqJ+X2rS4gG8dKP5f8gv
	 v8Vtsl5MFXTvtPbp7Qkh/Zgg5EtmhmwzHhwM5auJCcVYGYySK4XI5yS65+i9I/ie+T
	 xr/53e6va11NJAvxMWagrpkb4Av1OB8mGnJ1bLwKPYZfnFD8uZRtuO3fLo8pRJnH7w
	 nWLYk3Xu5Xx3reheXiEHUtn0LVLPtClgIxGI1sUBq8qglftk/X3sFgHcMUicru7FMD
	 OvJ9UnHXY62/w==
Message-ID: <sashiko-outbox-263366@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 10/10] tools/perf: Add RISC-V CounterIDMask event
 field
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-counter_delegation-v10-10-f1cf3eba83ab@meta.com>
References: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
 <20261211-counter_delegation-v10-10-f1cf3eba83ab@meta.com>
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
Date: Fri, 11 Dec 2026 12:21:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf jevents: counterid_mask term breaks JSON events in SBI
  PMU mode
- [Medium] perf: JsonEvent.__init__() overwrites CounterIDMask for
  ArchStdEvent
--

commit f8c59b6cf32f192dcd5247b8ac12c1dd61b395b6
Author: Atish Patra <atish.patra@linux.dev>

tools/perf: Add RISC-V CounterIDMask event field

This commit adds the RISC-V CounterIDMask JSON event field to jevents.py so
it emits a counterid_mask=3D term in compiled event alias strings.

> diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jev=
ents.py
> index 862b24e0a2fba..bbef8fe3022d3 100755
> --- a/tools/perf/pmu-events/jevents.py
> +++ b/tools/perf/pmu-events/jevents.py
> @@ -390,6 +390,7 @@ class JsonEvent:
>          ('EnAllSlices', 'enallslices=3D'),
>          ('SliceId', 'sliceid=3D'),
>          ('ThreadMask', 'threadmask=3D'),
> +        ('CounterIDMask', 'counterid_mask=3D'),
>      ]
>      for key, value in event_fields:
>        if key in jd and not is_zero(jd[key]):

[Severity: Medium]
Does emitting counterid_mask=3D break JSON events when the CPU runs in SBI
PMU mode?

In drivers/perf/riscv_pmu_sbi.c, rvpmu_device_probe() exposes
format/counterid_mask only in riscv_cdeleg_pmu_attr_groups and omits it
from riscv_sbi_pmu_attr_groups.

When counter delegation is unavailable (such as in a KVM guest inheriting
the host mvendorid/marchid/mimpid), perf still matches the same JSON event
table.  pmu_config_term() then rejects the event with -EINVAL because
pmu_find_format() cannot find counterid_mask.

Emitting the built-in config2=3D term instead, or tolerating a missing
counterid_mask format attribute, would avoid breaking non-delegated setups
since SBI PMU mode ignores attr.config2.

[Severity: Medium]
Can the ArchStdEvent handling later in JsonEvent.__init__() silently drop
counterid_mask=3D?

After the event_fields loop appends counterid_mask=3D to event, the
arch_std block overwrites event whenever no explicit encoding field is
present:

tools/perf/pmu-events/jevents.py:JsonEvent.__init__() {
    ...
        if ('EventCode' not in jd and 'ExtSel' not in jd and
            configcode is None and eventidcode is None and
            legacy_hw_config is None and legacy_cache_config is None):
          event =3D _arch_std_events[arch_std.lower()].event
    ...
}

For RISC-V arch-standard cycles and instructions entries (which have no
EventCode), a vendor event combining ArchStdEvent with CounterIDMask loses
counterid_mask=3D and leaves attr.config2 as 0.

In drivers/perf/riscv_pmu_sbi.c, get_deleg_fixed_hw_idx() then fails to
select the fixed counter, and rvpmu_deleg_ctr_get_idx() falls back to a
programmable counter with event code 0.

Resolving the base event string from _arch_std_events before appending
event_fields would preserve counterid_mask=3D on ArchStdEvent entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-counter_de=
legation-v10-0-f1cf3eba83ab@meta.com?part=3D10
