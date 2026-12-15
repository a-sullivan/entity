#ifndef PROBLEM_GENERATOR_H
#define PROBLEM_GENERATOR_H

#include "enums.h"
#include "global.h"

#include "arch/kokkos_aliases.h"
#include "traits/pgen.h"
#include "utils/numeric.h"

#include "framework/domain/metadomain.h"
#include "framework/parameters/parameters.h"

#include <string>

namespace user {
    using namespace ntt;

    enum class L_Distribution : uint8_t {
        sin2,
        sin4,
    };

    template <Dimension D>
    struct InitFields{
        InitFields(real_t b0, real_t rstar, real_t Chi, real_t V_r, const std::string& L_distribution)
         : B0 {b0}
         , r_star {rstar}
         , chi {Chi}
         , v_r {V_r}
         , L_dist {L_distribution == "sin2" ? L_Distribution::sin2
                                            : L_Distribution::sin4} {}

        Inline auto bx1(const coord_t<D>& x_Ph) const -> real_t {
            return ZERO;
        }

        Inline auto bx2(const coord_t<D>& x_Ph) const -> real_t {
            return ZERO;
        }
        Inline auto bx3(const coord_t<D>& x_Ph) const -> real_t {
            const real_t B_amp = B0*(r_star/x_Ph[0]); 
            real_t B_amp_scale;
            if (math::sin(x_Ph[1]) > math::cos(chi)){
                B_amp_scale =  ONE/static_cast<real_t>(constant::HALF_PI) * math::asin(math::max(-ONE, math::min(ONE, ONE/(math::tan(chi)*math::tan(x_Ph[1]))))); // striped wind wedge
            } else if (x_Ph[1] <= static_cast<real_t>(constant::HALF_PI)-chi){
                B_amp_scale = ONE;
            } else {
                B_amp_scale = -ONE;
            }
            if (L_dist == L_Distribution::sin2){
                return B_amp_scale*B_amp*math::sin(x_Ph[1]);
            } else  {
                return B_amp_scale*B_amp*SQR(math::sin(x_Ph[1]));
            }
            
        }

        Inline auto ex1(const coord_t<D>& x_Ph) const -> real_t {
            return ZERO;
        }

        Inline auto ex2(const coord_t<D>& x_Ph) const -> real_t {
            return v_r*bx3(x_Ph);
        }

        Inline auto ex3(const coord_t<D>& x_Ph) const -> real_t {
            return ZERO;
        }

        private:
        const real_t B0, r_star, chi, v_r;
        const L_Distribution L_dist;

    };

    template <SimEngine::type S, class M>
    struct PGen {
        static constexpr auto D { M::Dim};
        // compatibility traits for problem generator
        static constexpr auto engines {
            ::traits::pgen::compatible_with<SimEngine::SRPIC> {}
        };
        static constexpr auto metrics {
            ::traits::pgen::compatible_with<Metric::Spherical, Metric::QSpherical> {}
        };
        static constexpr auto dimensions { ::traits::pgen::compatible_with<Dim::_2D> {}};
        const std::string L_dist;
        // parameters related to the boundary condition
        const real_t L, L_0, sigma0, r_star,  chi_deg, chi;
        // needed for computing plasma density as well as E
        const real_t gamma_wind, v_r_wind;
        // magnitude of B at surface
        const real_t rho_surf, B0;
        
        InitFields<D> init_flds;
        


        PGen(const SimulationParams& p, const Metadomain<S, M>& m)
            : L {p.template get<real_t>("setup.L", ONE)}
            , L_dist { p.template get<std::string>("setup.L_distribution", "sin2")}
            , L_0 {static_cast<real_t>(constant::TWO_PI)*(L_dist == "sin2" ? static_cast<real_t>(4.0/3.0 ) : static_cast<real_t>(16.0/15.0))}
            , r_star {m.mesh().extent(in::x1).first}
            , sigma0 {p.template get<real_t>("setup.sigma0", static_cast<real_t>(10))}
            , gamma_wind {p.template get <real_t>("setup.gamma_wind", static_cast<real_t>(10))}
            , v_r_wind {math::sqrt(ONE-ONE/SQR(gamma_wind))}
            , rho_surf {L/(L_0*(ONE+sigma0)*SQR(gamma_wind)*v_r_wind *SQR(r_star))}
            , B0 {gamma_wind*math::sqrt(rho_surf*sigma0)}
            , chi_deg {p.template get<real_t>("setup.chi", static_cast<real_t>(45) )} // default to chi = 45 deg, chi is taken in in degrees and then converted to radians
            , chi {chi_deg*static_cast<real_t>(constant::PI)/static_cast<real_t>(180)} // assign chi in radians
            , init_flds {B0, r_star, chi, v_r_wind, L_dist} {}

        auto MatchFields(simtime_t) const -> InitFields<D>{
            return init_flds;
        }
            
    };
} // namespace user
#endif