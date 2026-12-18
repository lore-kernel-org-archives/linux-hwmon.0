Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608491;
	b=256LZKbzIw9LfQDAL66kb/NbIqkkys9Nw+TnYB+guesvhzS5nqPgLAZwaBt8GeZxN9d6
	 tsMr5ZClL4zKvvLCwI4pDF9P32nuXdBEtGe3FmkZIXR5N4/nf8d2xapdkBm0NrBzBZZvt
	 7lDyk4QEPgvGMREQJqMFnWrlnWlQveuJv0V6+zehbC6K3ldn+tOtx11mKixZYs/Ui+wju
	 AUAbC/Y3B9vWKFd/NrkuHRck752VbNtv7aH377xsgIFiozDUuezgxQYl2NBYpKlMeWywU
	 2VVcqsP66IHJwd5swTkpOZhPidIsgGCoPGis18VpUdgbODRJ/GbIhUz4nqiRl5njxWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608491;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xCEOX++xB7TPvnNun2Cifbif9ap8KiYV9/RdSUWSqQw=;
	b=dMpa/HL4NBYH9Mw88Kuv4vf3iICgTLQKP2SP7jq5UBWX/3TYnJOw4zej8UuGkQwdAR5F
	 jUWF2XPIciPBP6FTJL+K6lppz8dnVcN2FmARaY9O/Jw7xm0+H/mhDRXzQjkkqM6XZn/pa
	 OzNf/ERko5Kr0Bod89phJhmxSblZXIY/QjAgxgpfV65SPL0NJpG768JxOjjRMGwieCSiW
	 AglLG7/nAW4mdL7+TA+PARLJxbiQNwOXOHUeRUMCCyyZvYPbNdqSfQ+nClLD92zUWdKw7
	 GiHE1REPgo8fAkECILlhppdh193C6yZgoO9SJvehUlQBmPSLJjfQh3tuckqLn+5GrPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5q9+4T0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42514606A32D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5q9+4T0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B55C31F000DD;
	Fri, 18 Dec 2026 15:41:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608490;
	bh=xCEOX++xB7TPvnNun2Cifbif9ap8KiYV9/RdSUWSqQw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D5q9+4T084TdNdL5cFma7tJduhGBjCbCZA/TLHwR9Vtf9igo+AHLy1BFgem1MLSRE
	 Cz3HKjQQ2EkJ1n90y8aaArNqDadgX0MdsBbKsq3Bw2B0Wc+rWIdn2Wcrk42VEnM8bh
	 hmabmf8K/O7OAaurft/MhmUACeYBxqyITTm0WqOxme4tM/uchRI6nn662QpkaTp8eT
	 bR+2PIfaUR5aBETX1ugUE7n7/UDFA149GnorTKxEX2WZETQtPF6uwuJmcGszQ8iUG8
	 tm9rl3aHX+Guq8SZz3WprSx901bJW47cUGBOy/cklwEVS4Bva2p9e/LOjXEVpG1Z9Y
	 n9947088xSCeA==
Message-ID: <sashiko-outbox-278065@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/20] hwmon: Various improvements around *_device_id
 arrays
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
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
Date: Fri, 18 Dec 2026 15:41:30 +0000

Sashiko has finished reviewing this 20-patch series:

- Patches 1, 2, and 5-19: no issues found.
- Patch 3 ("hwmon: (pmbus/max20751) Unconditionally reference of..."): 1
  potential issue (1 Low)
- Patch 4 ("hwmon: (isl28022) Reference of device table in drive..."): 1
  potential issue (1 Low)
- Patch 20: skipped (not reviewed).

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797606280.gi=
t.u.kleine-koenig@baylibre.com
