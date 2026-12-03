Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288251;
	b=Oy3jhJgWa7akxeJrAUX6e57r+xSstsoejrh5087/s3L7pmtjWqlFujSDz3ZNdn2fFzD5
	 pAiJtIzw5NT8cqzsecN/j1HFuWMA8KskPYf/3rWeq4JDZ35XaIIqk+pyt74+pEFnOTVrP
	 eHOcc5hk+Hl+D29vpxZJA5DuWHevHpJsuzLnt+jRDZJGi+AuUlQ793r+RUSod0Mzrv1hl
	 z+Nq1Jz44PWf9UCL7StpCx2jzDEoFf64G0xYu8WtWqfirjscxDay84CW8+pEbZK+uHIWe
	 cMfLvjMpRCeUQ24iY66VXwY2f51X+6I1hz4ATax4GmxJqmYYVdfPznlA95ZqkrbayVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288251;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=suei7n3k4t/9fd6zX4AicjHTkO29XO24lI7PEa0X9ME=;
	b=EnrpdxWvLSFPCd//RVp2uciDikHQnE2fPDmLl+28cb89vV1tissOfRhAaNUkADOVGWvR
	 OkdUP/drm0jNs1qUJo0jnobk6Z0/IqJ0Smie+GYHHc1M3uqXFY+Kiuae9HXYPBqXlXeql
	 4aQky6XoVXmJCSrIUZ0z3JF9oD63WmKR/GnvAT5FjePDn50Hpk0cfUp7CnZSqcGIwzAef
	 W/yoHem7tjRRBflqCaT8mZYV8O1Ub1h+utVS/BBQuYS/Cl2ohJt9XVwS+VG41nSx39Jq5
	 l1h+1W2xP4uhq8ODQw0eUS0n65Wmkwo8HDXyq4oenyx6rIye/v1kQT0LQjm5yGweEkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlKPNDSy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79ED8606A33E;
	Thu,  3 Dec 2026 08:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlKPNDSy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A7D1F0089C;
	Thu,  3 Dec 2026 08:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796288251;
	bh=suei7n3k4t/9fd6zX4AicjHTkO29XO24lI7PEa0X9ME=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RlKPNDSyauEqsiWyVium0iR7KRlnZhF2OmO0Z7LR6Akq8hOTe0/DpS9jUd7ehS17C
	 xSkdblh1YuYecl7PYStkB20+Z8T6YbtxOXP5C0R0u/oTcagX8Ld9IgSQMqtoQgHtC8
	 kw86xl5i/hGai9Y+CzGqYPXknTIYTBqZxsLUfn9cZaHMuERkc70UoFcuC8gOT0qffO
	 2+EA3JEs/c3iRhIJHYotxW8u+vlhACuj9R7N9S+Onx2k00+088CtWz9koELO7/vsoq
	 EZ5ueEWPhSB6V9ECyC1PxxFFep08F5vPIutpqfKoLNenkx156Lt21lukfIdVfd9Ztk
	 bpTvg8nygx9og==
Message-ID: <sashiko-outbox-247400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/2] dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
Reply-To: sashiko-reviews@lists.linux.dev
To: hsyemail2@gmail.com
Cc: devicetree@vger.kernel.org, linux-hwmon@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261203084635.5694-2-syhuang3@nuvoton.com>
References: <20261203084635.5694-1-syhuang3@nuvoton.com>
 <20261203084635.5694-2-syhuang3@nuvoton.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 08:57:30 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: hwmon: commit message omits hardware rationale for
  NCT7719W
--

commit 782cd51dbfd8f7b51e1b7efeb1c1bc6d065413b1
Author: Sheng-Yuan Huang <syhuang3@nuvoton.com>

> dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
>
> Add the Nuvoton NCT7719W compatible to the TMP401 hwmon binding.
> Disallow TI-specific properties for this device.
>
> Signed-off-by: Sheng-Yuan Huang <syhuang3@nuvoton.com>

[Severity: Low]
Could the commit message explain the hardware rationale for adding
nuvoton,nct7719w to ti,tmp401.yaml without a fallback compatible?

Sibling Nuvoton sensors (nct7716, nct7717, nct7718) are documented in
Documentation/devicetree/bindings/hwmon/national,lm90.yaml.  Without
context, it is unclear why NCT7719W belongs in ti,tmp401.yaml instead
or why it cannot fall back to a TMP43x compatible.

It would also help to note that NCT7719W shares the TMP432 channel
layout with different register and encoding details, and lacks
extended-range, n-factor, and beta-compensation support in hardware
rather than merely in the driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203084635.5694=
-1-syhuang3@nuvoton.com?part=3D1
