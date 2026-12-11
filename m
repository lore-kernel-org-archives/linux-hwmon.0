Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963540;
	b=dXCLGYVMwgskNsi0V4UUvxCYa3JmOHXhvahUoBruie0I7JBhr//zl3zGzo3RzA0jUHRs
	 25Fg/3REkMy/oOsW/jb72MXGi//LFQXKzUfkbA0kFIK4i/lwUrMV+57jWO0fr/vMW+LXH
	 +YXxD6OJBSoMav5QG/IKPRUhI56UIya4PMyfg/g34U8m4/z63cZo+c0BiJ2T4XidcyssC
	 U71EGe2EvSVR6dUcXCBurYJxDoL81Y1/2jvTK5HjQBv8T82OroYvOg7j4OvKEIkJSddqi
	 nAqcBYqyuPBu+oBrxBuK10zZwtLGyyOGWUUO1kDXjALKyRNBkIKCXTa+NhJVpqAJ8Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963540;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zd8ke7edmjIOBXyJfv40be6M3GLLQB3Qdhx8E0FHOjk=;
	b=TUHsXXkny0db6GyPjSRykrzKENplG2oyNavLedvUhrSiMyDz8f3S9mwUisX/N6rohX/4
	 NlFRYnz/7TsP0OOwff80Fnm/a5B5r95PL1qFZM4+JLdeJfk50Jv+wqxf71LluFCFnM+rC
	 Zl8Jx1bYi6XQYNzFql7mNUEB4oxKWj3rBUISqOSU7pxYYAWYnDWKU3VVN/rj4axkJAzg2
	 Or920yb+L/855DBRBCU3va7FemG9fI8IPYgeXv+KinKp1kVecAg4xGRb/pmYpr4Y+Otq6
	 D7W5eT/a6P3dj1smbKxI8O8el6YnEl/GcI8ya0ZjNIyzIIhZ/HqidwksmyHVQHLMkxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXM73818;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94622606A31D
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 04:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXM73818
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 123001F00A11;
	Fri, 11 Dec 2026 04:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796963540;
	bh=zd8ke7edmjIOBXyJfv40be6M3GLLQB3Qdhx8E0FHOjk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EXM73818+EX7n6BVXv72x2A3YNs4v4VXBdLif0ZKVrqNF9d9Okgx1BCJSkY+Kfk4q
	 PYq75KpHakRimRqr2IEZXnthm4qa1ZbJBto5T1JsS5Rxdz9vQ1DwRNL05emx+yD3pg
	 WVb9gR8kdMkP5hTo6bN9cOti6YDd4KrP9nNYUoKaWQk9oCyO8+luH2fg+tui1dI06h
	 XY67H+L8jzk6aKO3+zorjJMhvFj+/Bqm7/wYUQzEJP4wcZGfey0qbiT2C+y2vepN1u
	 MtEoUlTzGuVL//W0Z/f70q1Fwrf5XlNZwJfjnLo/PfhkcRKI0zSKLN0+wr3s3Ogouh
	 Jqheen0nevPlw==
Message-ID: <sashiko-outbox-262576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] hwmon: (it87) Fix limit overflows and the pwm4-6
 auto attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261211042431.787217-1-rosenp@gmail.com>
References: <20261211042431.787217-1-rosenp@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 04:32:18 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211042431.7872=
17-1-rosenp@gmail.com
