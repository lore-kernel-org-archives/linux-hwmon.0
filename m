Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756656;
	b=c6WkwJjfOYa1m8NapZDw12uPXusFldW+lmVg3ubmm4upgUJxI9Ii9MPfV+LBdyghvZBC
	 kD9W4RYGw4ySr3ha3BSWEWJr6TyPxx0EjN18ZxWtFGGp4dnCst2RRpzWIiIRzH7xouaCW
	 t4MYPcN0JCb3sFs4OShWbTDeKvpjH3sM/oV/LTjr3mMr5bPQWRMoJPcrskE7xho+ycnuR
	 KX1+ftxv+c2yo5fnu30ETAsz965CXl+N1jNDsmMNKj9K2wX5bhNWRlP5UYCznWMmRHPMP
	 PQ6gxpVrNt3ncgkv1+oHQ1DrqF1d65ABFRYQry/EcYpnJXCs37N8RtwdGZFiF5FYQVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756656;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=vFNfmPY+RmmZexZYqY0H/QNsG6Ks82GecJMWILX+zdw=;
	b=GFUcQ/EwAsUaBFJdoy7IXEIqSh8vIGxjLeiPtlO2d/cizYG3ofL/FjiNgEzsRKNke5PG
	 r6kkmKZs39z3G6FnDb7jMFq4kYwNjmb3Li73mcugW++Ayzpfv67e1gsZK3lLDlBKwRHH1
	 9u4Osn9VBjbTuDwdcw9iCgBulsExYwcjWQKBlsaA/M+3iJ8Lua/4felEZaqPx8dw7syrC
	 7vK21Giwe/cmKSBClef1K/Z2gJbr51lY8RMUC4MxEU+9jm7Pq+NtJ/YLj541Y1nQ7MrrA
	 tRa2qNznzzvZTu/D3/4k2m5ghtfx6YwpGQGOXE3MXAdLP38wvrrefNCz7nQncF29T0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMUqLWom;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9F5606A31D;
	Tue,  8 Dec 2026 19:04:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMUqLWom
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290191F00936;
	Tue,  8 Dec 2026 19:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756656;
	bh=vFNfmPY+RmmZexZYqY0H/QNsG6Ks82GecJMWILX+zdw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cMUqLWomMkF8Az3b0jcWjst2jHLbm5Q7WipLnfqie5XID8EBi0gyX52yEjs6p2YJG
	 r4onzfynQx0vtbqGiFSRV5MOkanZNXHosOy79H/aEaob/5G1RaBz7yT0kObcZFUulx
	 Im28k2e3TTgMdQBZsPYZKydJ2Ui6yTkdKE8XFNsxEHPf3utuaJqkIeOqvlYcz1G28T
	 io0MKrHZnaxKjleL7JZFwWVUYYC8XTih/M56KbNO5rz+nFDSRno5A80ujYBkzqP9Ha
	 iR/0QGFg0R/B6BePlMPShq7l8udtflL60XEYwovcK7jmZvt05FeNm5nhnZKNLcaElY
	 4vVwUsTF7j+Sg==
Date: Tue, 8 Dec 2026 19:04:11 +0000
From: Conor Dooley <conor@kernel.org>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Guenter Roeck <linux@roeck-us.net>, Cosmo Chou <chou.cosmo@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-hwmon@vger.kernel.org,
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: trivial-devices: Add MPS MP9946
Message-ID: <20261208-avenue-hydrant-d03f37f5c063@spud>
References: <20261208154214.4116969-1-dawid.glazik@linux.intel.com>
 <20261208154214.4116969-2-dawid.glazik@linux.intel.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="XWTDZkxJAfa5dqpI"
Content-Disposition: inline
In-Reply-To: <20261208154214.4116969-2-dawid.glazik@linux.intel.com>

--XWTDZkxJAfa5dqpI
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--XWTDZkxJAfa5dqpI
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhUqwAKCRB4tDGHoIJi
0sxGAQDx/hdSPLPTqxQkave0i4S+I+AHsk3mYnDMXRDoLPs4zAEAl3iTBj33UHQU
hSXVlaM+mgbBWB2gt2liOV/NCr7NgQ0=
=ZjP/
-----END PGP SIGNATURE-----

--XWTDZkxJAfa5dqpI--
