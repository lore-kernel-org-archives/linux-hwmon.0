Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670093;
	b=1eL37TLaFZqqqssurJR16tH9pkvrwvOxX1riOG+bN+/104J9rscKArwLJFkvAeXTK6e/
	 Rf3/W2XmMEh0hEBuUnxTinETJfZP2QSao0jV7mrJ6tykFgElN7qdJCBl7RV1qVqP3iCep
	 i1jmNfhMNmx5MF6ypi6Xs2r3aP26R75P05FiZTJD75jcz1avWS7wKwAJOSBKMsVrT7I0I
	 Y/ZbjqWtvGHZb6TkmNwe8zpD9QW8XJsC+MxG0Avyisc6TOiwk4zHCuYsbCfhjMx9bOHtv
	 1LdjAn88VP5Klw6OqLTEVLIiEan7nNpeYO0MXLyt867ljJ9Skw7NHHw2yTtcu/irfWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670093;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zX9L2E2wNfZMDUiORXLO4V/zYItgKaCXylILo2e15l8=;
	b=ywcKLEatUuUrI/geyXEAX59lm9vesdvUZBWngMIqXTluFRRQmm3Rv5/ZuOi+zRZLuGzZ
	 wqkeq4d+zf2P8JVBJYHga4e+a0psVDU5ZUFBq3qZdVOH3BcanIH1cDVrDl8TxZ+JGYSpM
	 BqgNS6vHcOFcrKdlyGz0Nmi9lyodz7/HHtcSQbJLA8EK+g/kztiCGMs92NtkxNaxulIAv
	 SjkdFZMt20gikhcMrDjyGzchX0G+nG0PaREP3t4o7N5CP7NwGenQ/hsUeO8nORdE2jJYh
	 ERBZF1Ltjw7B+RP1PdPypdCLaZw/AEBbQxwlDdQw4DVmHdzPiVesbBNS3QmKVojXyyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nI9TYWEu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC77606A339;
	Mon,  7 Dec 2026 19:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nI9TYWEu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCBE71F00936;
	Mon,  7 Dec 2026 19:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670093;
	bh=zX9L2E2wNfZMDUiORXLO4V/zYItgKaCXylILo2e15l8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nI9TYWEu4+m8xYXqtWfFa+WYjhfU1oWXZGRqu0mTw9r3xaPm8SavHyglhXqTypH34
	 AAwHNc/b6S8+eLtklbsDSW0oAhJyxZz5hpdORL/g1CWFF4Lbt3Qxi5LjNhMi87LMxk
	 KKQwDWw1R77jr5nYjTO7nYHFDcPo/T1lSgzv31eOJFdbpJRHf+NOkc1U9EnC/WNkjy
	 wL5/mgC03QRV5P4aJDW3amrZ5Q4C1juFtGqTI+s6lvgQSZs/F0FhEQ/sulQe2i2kye
	 pevolQ2Zphnj9DYapI+NzTyUOL9QBmguFm78fo1HWzGCFt26h4V8R4WSsULHZCizl3
	 +2V94+qDfYkJw==
Date: Mon, 7 Dec 2026 19:01:29 +0000
From: Conor Dooley <conor@kernel.org>
To: Bruno Thomsen <bruno.thomsen@gmail.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: Re: [PATCH v3 1/2] dt-bindings: hwmon: ti,tmp401: Add channel nodes
 with label property
Message-ID: <20261207-unlocking-portfolio-96dc97ab074e@spud>
References: <20261206163717.13924-1-bruno.thomsen@gmail.com>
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
	protocol="application/pgp-signature"; boundary="gTYRQj2JSpjY0tbz"
Content-Disposition: inline
In-Reply-To: <20261206163717.13924-1-bruno.thomsen@gmail.com>

--gTYRQj2JSpjY0tbz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--gTYRQj2JSpjY0tbz
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcCiQAKCRB4tDGHoIJi
0sGpAP9erTh/fiDReQKj/6fEzjszEsJ7+6k1JtPFgLMWSHWD6gD/V2EUKm4mhtx1
NaVX9TIM09Efn0Gls7os18RmbTf5twY=
=wkLg
-----END PGP SIGNATURE-----

--gTYRQj2JSpjY0tbz--
